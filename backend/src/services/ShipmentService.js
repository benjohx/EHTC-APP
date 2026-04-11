const { v4: uuidv4 } = require('uuid');
const {
  sequelize,
  Shipment,
  ShipmentItem,
  ShipmentTracking,
  Payment,
  Branch,
  User,
} = require('../models');
const { triggerShipmentWebhooks } = require('../utils/webhook');
const { Op } = require('sequelize');

class ShipmentService {
  // Generate unique tracking number
  static generateTrackingNumber() {
    const timestamp = Date.now().toString(36).toUpperCase();
    const random = Math.random().toString(36).substring(2, 8).toUpperCase();
    return `LSP-${timestamp}-${random}`;
  }

  // Create shipment
  static async createShipment(shipmentData, userId) {
    const t = await sequelize.transaction();
    try {
      // For API key requests userId is null; derive company from branch or shipmentData.
      let sender = null;
      if (userId) {
        sender = await User.findByPk(userId, { transaction: t });
        if (!sender) throw new Error('Sender user not found');
      }

      const trackingNumber = this.generateTrackingNumber();

      let senderInfo = sender
        ? { name: `${sender.firstName} ${sender.lastName}`, email: sender.email, phone: sender.phone, address: null }
        : { name: 'API', email: null, phone: null, address: null };

      let senderType = 'INDEPENDENT_USER';
      // companyId is NEVER taken from shipmentData — always derived from the sender or branch.
      let companyId = sender?.companyId || null;
      let branchId = shipmentData.departmentBranchId || null;

      // If a branch is specified, enforce it belongs to the sender's company.
      if (branchId) {
        const branch = await Branch.findByPk(branchId, { transaction: t });
        if (branch) {
          // Cross-tenant check: if sender has a company, branch must belong to it.
          if (sender?.companyId && branch.companyId !== sender.companyId) {
            throw new Error('Branch does not belong to your company');
          }
          senderInfo = { name: branch.name, email: branch.email || sender?.email, phone: branch.phone || sender?.phone, address: branch.address };
          senderType = 'BRANCH';
          companyId = branch.companyId;
        }
      } else if (sender?.branchId) {
        // Fallback to sender's assigned branch.
        const branch = await Branch.findByPk(sender.branchId, { transaction: t });
        if (branch) {
          senderInfo = { name: branch.name, email: branch.email || sender.email, phone: branch.phone || sender.phone, address: branch.address };
          senderType = 'BRANCH';
          companyId = branch.companyId;
          branchId = branch.id;
        }
      }

      const shipment = await Shipment.create({
        trackingNumber,
        senderId: userId || null,
        senderType,
        senderName: senderInfo.name,
        senderEmail: senderInfo.email,
        senderPhone: senderInfo.phone,
        senderAddress: senderInfo.address,
        receiverName: shipmentData.receiverName,
        receiverEmail: shipmentData.receiverEmail,
        receiverPhone: shipmentData.receiverPhone,
        receiverAddress: shipmentData.receiverAddress,
        receiverCity: shipmentData.receiverCity,
        companyId,
        departmentBranchId: branchId,
        status: 'PENDING',
        priority: shipmentData.priority || 'NORMAL',
        totalAmount: shipmentData.totalAmount || 0,
        currency: shipmentData.currency || 'RWF',
        totalWeight: shipmentData.totalWeight || null,
        weightUnit: shipmentData.weightUnit || 'KG',
        insuranceAmount: shipmentData.insuranceAmount || null,
        references: shipmentData.references || null,
        estimatedDeliveryTime: shipmentData.estimatedDeliveryTime,
      }, { transaction: t });

      if (shipmentData.items && shipmentData.items.length > 0) {
        const items = shipmentData.items.map(item => ({
          shipmentId: shipment.id,
          commodity: item.commodity,
          description: item.description,
          quantity: item.quantity,
          unit: item.unit,
          unitPrice: item.unitPrice,
          totalPrice: item.quantity * item.unitPrice,
          weight: item.weight,
          weightUnit: item.weightUnit,
          currency: item.currency || 'RWF',
        }));
        await ShipmentItem.bulkCreate(items, { transaction: t });
      }

      await ShipmentTracking.create({
        shipmentId: shipment.id,
        status: 'PENDING',
        description: 'Shipment created and awaiting confirmation',
        updatedBy: userId || null,
      }, { transaction: t });

      await Payment.create({
        shipmentId: shipment.id,
        amount: shipmentData.totalAmount || 0,
        currency: shipmentData.currency || 'RWF',
        status: 'PENDING',
        paymentMethod: shipmentData.paymentMethod || 'CASH',
        dueDate: shipmentData.dueDate,
      }, { transaction: t });

      await t.commit();

      if (companyId) {
        await triggerShipmentWebhooks(companyId, 'shipment.created', shipment);
      }

      return shipment;
    } catch (error) {
      await t.rollback();
      throw error;
    }
  }

  // Update shipment (only if not departed)
  static async updateShipment(shipmentId, updates) {
    try {
      const shipment = await Shipment.findByPk(shipmentId);
      if (!shipment) {
        throw new Error('Shipment not found');
      }

      // Check if shipment has departed
      if (shipment.status === 'DEPARTED' || shipment.status === 'IN_TRANSIT' ||
          shipment.status === 'DELIVERED') {
        throw new Error('Shipment cannot be edited after departure');
      }

      await shipment.update(updates);
      return shipment;
    } catch (error) {
      throw error;
    }
  }

  // Confirm shipment
  static async confirmShipment(shipmentId, userId) {
    try {
      const shipment = await Shipment.findByPk(shipmentId);
      if (!shipment) {
        throw new Error('Shipment not found');
      }

      if (shipment.status !== 'PENDING') {
        throw new Error('Only pending shipments can be confirmed');
      }

      await shipment.update({ status: 'CONFIRMED' });

      await ShipmentTracking.create({
        shipmentId,
        status: 'CONFIRMED',
        description: 'Shipment confirmed',
        updatedBy: userId,
      });

      if (shipment.companyId) {
        await triggerShipmentWebhooks(
          shipment.companyId,
          'shipment.confirmed',
          shipment
        );
      }

      return shipment;
    } catch (error) {
      throw error;
    }
  }

  // Dispatch shipment
  static async dispatchShipment(shipmentId, dispatchData, userId) {
    try {
      const shipment = await Shipment.findByPk(shipmentId);
      if (!shipment) {
        throw new Error('Shipment not found');
      }

      if (shipment.status !== 'CONFIRMED') {
        throw new Error('Only confirmed shipments can be dispatched');
      }

      // If the shipment has no company yet, claim it for the dispatcher's company
      const dispatcher = await User.findByPk(userId, { attributes: ['companyId'] });
      const claimedCompanyId = shipment.companyId || (dispatcher?.companyId ?? null);

      const departureTime = new Date();
      await shipment.update({
        status: 'DEPARTED',
        departureTime,
        transporterId: dispatchData.transporterId,
        vehicleId: dispatchData.vehicleId,
        companyId: claimedCompanyId,
        canBeEdited: false,
      });

      await ShipmentTracking.create({
        shipmentId,
        status: 'DEPARTED',
        description: dispatchData.notes || 'Shipment has been dispatched',
        updatedBy: userId,
        location: dispatchData.location,
        latitude: dispatchData.latitude,
        longitude: dispatchData.longitude,
      });

      if (claimedCompanyId) {
        await triggerShipmentWebhooks(claimedCompanyId, 'shipment.dispatched', shipment);
      }

      return shipment;
    } catch (error) {
      throw error;
    }
  }

  // Update shipment in transit
  static async updateInTransit(shipmentId, trackingData, userId) {
    try {
      const shipment = await Shipment.findByPk(shipmentId);
      if (!shipment) {
        throw new Error('Shipment not found');
      }

      const newStatus = trackingData.status || 'IN_TRANSIT';
      await shipment.update({ status: newStatus });

      await ShipmentTracking.create({
        shipmentId,
        status: newStatus,
        location: trackingData.location,
        latitude: trackingData.latitude,
        longitude: trackingData.longitude,
        description: trackingData.description || trackingData.notes || 'Shipment status updated',
        updatedBy: userId,
      });

      if (shipment.companyId) {
        await triggerShipmentWebhooks(
          shipment.companyId,
          'shipment.in_transit',
          shipment
        );
      }

      return shipment;
    } catch (error) {
      throw error;
    }
  }

  // Deliver shipment
  static async deliverShipment(shipmentId, deliveryData, user) {
    try {
      const shipment = await Shipment.findByPk(shipmentId);
      if (!shipment) {
        throw new Error('Shipment not found');
      }

      // COMPANY_AGENT can only receive shipments destined for their branch
      if (user.role === 'COMPANY_AGENT') {
        if (shipment.companyId !== user.companyId) {
          throw new Error('Access denied');
        }
        if (shipment.departmentBranchId !== user.branchId) {
          throw new Error('Access denied - shipment not destined for your branch');
        }
        if (!['DEPARTED', 'IN_TRANSIT'].includes(shipment.status)) {
          throw new Error('Shipment must be in transit to be received');
        }
      }

      const deliveryType = deliveryData.type || 'FULL'; // FULL, PARTIAL, REJECT
      const deliveredAt = new Date();

      await shipment.update({
        status: 'DELIVERED',
        deliveryType,
        deliveryNotes: deliveryData.notes,
        deliveredAt,
        deliveredBy: user.id,
      });

      // Update payment status if full delivery
      if (deliveryType === 'FULL') {
        const payment = await Payment.findOne({
          where: { shipmentId }
        });
        if (payment) {
          await payment.update({ status: 'COMPLETED', paidAt: deliveredAt });
        }
      }

      await ShipmentTracking.create({
        shipmentId,
        status: 'DELIVERED',
        location: deliveryData.location,
        latitude: deliveryData.latitude,
        longitude: deliveryData.longitude,
        description: `Shipment delivered (${deliveryType})`,
        updatedBy: user.id,
        proofOfDelivery: deliveryData.proofOfDelivery,
      });

      if (shipment.companyId) {
        await triggerShipmentWebhooks(
          shipment.companyId,
          'shipment.delivered',
          shipment
        );
      }

      return shipment;
    } catch (error) {
      throw error;
    }
  }

  // Get shipment with full details
  static async getShipmentById(shipmentId) {
    try {
      const shipment = await Shipment.findByPk(shipmentId, {
        include: [
          {
            model: ShipmentItem,
            as: 'items',
          },
          {
            model: ShipmentTracking,
            as: 'tracking',
            order: [['createdAt', 'DESC']],
          },
          {
            model: Payment,
            as: 'payment',
          },
          {
            model: User,
            as: 'sender',
            attributes: ['id', 'firstName', 'lastName', 'email', 'phone'],
          },
          {
            model: User,
            as: 'transporter',
            attributes: ['id', 'firstName', 'lastName', 'email', 'phone'],
          },
        ],
      });

      return shipment;
    } catch (error) {
      throw error;
    }
  }

  // List shipments with filters
  static async listShipments(filters = {}, limit = 20, offset = 0) {
    try {
      const where = {};
      const include = [];

      if (filters.status) {
        where.status = filters.status;
      }
      if (filters.companyId) {
        where.companyId = filters.companyId;
      } else if (['COMPANY_ADMIN', 'DISPATCH_AGENT', 'RECOVERY_OFFICER', 'COMPANY_AGENT'].includes(filters.userRole) && filters.userCompanyId) {
        where.companyId = filters.userCompanyId;
      }
      if (filters.userRole === 'INDEPENDENT_USER' && filters.userId) {
        where.senderId = filters.userId;
      }
      if (filters.senderId) {
        where.senderId = filters.senderId;
      }
      if (filters.transporterId) {
        where.transporterId = filters.transporterId;
      }
      if (filters.trackingNumber) {
        where.trackingNumber = {
          [Op.like]: `%${filters.trackingNumber}%`
        };
      }
      if (filters.dateFrom && filters.dateTo) {
        where.createdAt = {
          [Op.between]: [new Date(filters.dateFrom), new Date(filters.dateTo)]
        };
      }

      const { count, rows } = await Shipment.findAndCountAll({
        distinct: true,
        where,
        include: [
          {
            model: ShipmentItem,
            as: 'items',
            attributes: ['id', 'commodity', 'quantity', 'totalPrice'],
          },
          {
            model: Payment,
            as: 'payment',
            attributes: ['status'],
          },
          {
            model: User,
            as: 'transporter',
            attributes: ['id', 'firstName', 'lastName'],
            required: false,
          },
        ],
        order: [['createdAt', 'DESC']],
        limit,
        offset,
      });

      return { count, shipments: rows };
    } catch (error) {
      throw error;
    }
  }

  // Get tracking history
  static async getTrackingHistory(shipmentId) {
    try {
      const tracking = await ShipmentTracking.findAll({
        where: { shipmentId },
        order: [['createdAt', 'DESC']],
      });

      return tracking;
    } catch (error) {
      throw error;
    }
  }

  // Update payment status (for recovery officers)
  static async updatePaymentStatus(shipmentId, data, user) {
    try {
      const shipment = await Shipment.findByPk(shipmentId);
      if (!shipment) {
        throw new Error('Shipment not found');
      }

      if (user.role === 'RECOVERY_OFFICER' && shipment.companyId !== user.companyId) {
        throw new Error('Access denied');
      }

      if (!['PENDING', 'COMPLETED', 'FAILED', 'REFUNDED'].includes(data.status)) {
        throw new Error('Invalid payment status');
      }

      const payment = await Payment.findOne({ where: { shipmentId } });
      if (!payment) {
        throw new Error('Payment not found for this shipment');
      }

      const updateData = { status: data.status };
      if (data.status === 'COMPLETED') {
        updateData.paidAt = new Date();
        updateData.paidBy = user.id;
      }
      if (data.transactionReference) {
        updateData.transactionReference = data.transactionReference;
      }
      if (data.notes) {
        updateData.notes = data.notes;
      }

      await payment.update(updateData);

      await ShipmentTracking.create({
        shipmentId,
        status: shipment.status,
        description: `Payment status updated to ${data.status} by recovery officer`,
        updatedBy: user.id,
      });

      return payment;
    } catch (error) {
      throw error;
    }
  }
}

module.exports = ShipmentService;
