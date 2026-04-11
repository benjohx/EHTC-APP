const ShipmentService = require('../services/ShipmentService');
const { Shipment } = require('../models');

class ShipmentController {
  static async createShipment(req, res) {
    try {
      const shipment = await ShipmentService.createShipment(
        req.body,
        req.user.id
      );

      res.status(201).json({
        message: 'Shipment created successfully',
        data: shipment,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  static async updateShipment(req, res) {
    try {
      const shipment = await ShipmentService.getShipmentById(req.params.id);
      if (!shipment) return res.status(404).json({ error: 'Shipment not found' });

      // Enforce tenant isolation before allowing any update.
      if (['COMPANY_ADMIN', 'DISPATCH_AGENT', 'RECOVERY_OFFICER', 'COMPANY_AGENT'].includes(req.user.role)) {
        if (shipment.companyId !== req.user.companyId) {
          return res.status(403).json({ error: 'Access denied' });
        }
      }
      if (req.user.role === 'INDEPENDENT_USER' && shipment.senderId !== req.user.id) {
        return res.status(403).json({ error: 'Access denied' });
      }

      const updated = await ShipmentService.updateShipment(req.params.id, req.body);
      res.json({ message: 'Shipment updated successfully', data: updated });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  static async confirmShipment(req, res) {
    try {
      const shipment = await ShipmentService.confirmShipment(
        req.params.id,
        req.user.id
      );

      res.json({
        message: 'Shipment confirmed',
        data: shipment,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  static async dispatchShipment(req, res) {
    try {
      const shipment = await ShipmentService.dispatchShipment(
        req.params.id,
        req.body,
        req.user.id
      );

      res.json({
        message: 'Shipment dispatched',
        data: shipment,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  static async updateTracking(req, res) {
    try {
      const shipment = await ShipmentService.updateInTransit(
        req.params.id,
        req.body,
        req.user.id
      );

      res.json({
        message: 'Tracking updated',
        data: shipment,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  static async deliverShipment(req, res) {
    try {
      const shipment = await ShipmentService.deliverShipment(
        req.params.id,
        req.body,
        req.user
      );

      res.json({
        message: 'Shipment delivered',
        data: shipment,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  static async getShipment(req, res) {
    try {
      const shipment = await ShipmentService.getShipmentById(req.params.id);

      if (!shipment) {
        return res.status(404).json({ error: 'Shipment not found' });
      }

      if (['COMPANY_ADMIN', 'DISPATCH_AGENT', 'RECOVERY_OFFICER', 'COMPANY_AGENT'].includes(req.user.role) && shipment.companyId !== req.user.companyId) {
        return res.status(403).json({ error: 'Access denied' });
      }

      if (req.user.role === 'INDEPENDENT_USER' && shipment.senderId !== req.user.id) {
        return res.status(403).json({ error: 'Access denied' });
      }

      res.json({
        message: 'Shipment retrieved',
        data: shipment,
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  static async listShipments(req, res) {
    try {
      const filters = {
        status: req.query.status,
        companyId: req.query.companyId,
        senderId: req.query.senderId,
        transporterId: req.query.transporterId,
        trackingNumber: req.query.trackingNumber,
        dateFrom: req.query.dateFrom,
        dateTo: req.query.dateTo,
        userRole: req.user.role,
        userCompanyId: req.user.companyId,
        userId: req.user.id,
      };

      const limit = parseInt(req.query.limit) || 20;
      const offset = parseInt(req.query.offset) || 0;

      const result = await ShipmentService.listShipments(filters, limit, offset);

      res.json({
        message: 'Shipments retrieved',
        data: {
          total: result.count,
          shipments: result.shipments,
          limit,
          offset,
        },
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  static async getTrackingHistory(req, res) {
    try {
      const shipment = await ShipmentService.getShipmentById(req.params.id);
      if (!shipment) {
        return res.status(404).json({ error: 'Shipment not found' });
      }
      if (['COMPANY_ADMIN', 'DISPATCH_AGENT', 'RECOVERY_OFFICER', 'COMPANY_AGENT'].includes(req.user.role) && shipment.companyId !== req.user.companyId) {
        return res.status(403).json({ error: 'Access denied' });
      }
      if (req.user.role === 'INDEPENDENT_USER' && shipment.senderId !== req.user.id) {
        return res.status(403).json({ error: 'Access denied' });
      }

      const tracking = await ShipmentService.getTrackingHistory(req.params.id);

      res.json({
        message: 'Tracking history retrieved',
        data: tracking,
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  // Public tracking endpoint (no auth required)
  static async publicTracking(req, res) {
    try {
      const { trackingNumber } = req.params;

      const shipment = await Shipment.findOne({
        where: { trackingNumber },
        include: [
          {
            model: require('../models').ShipmentTracking,
            as: 'tracking',
            attributes: ['status', 'location', 'description', 'createdAt'],
            order: [['createdAt', 'DESC']],
          },
          {
            model: require('../models').User,
            as: 'transporter',
            attributes: ['id', 'firstName', 'lastName'],
            required: false,
          },
        ],
        attributes: [
          'id',
          'trackingNumber',
          'status',
          'receiverName',
          'receiverCity',
          'receiverAddress',
          'receiverPhone',
          'totalAmount',
          'currency',
          'estimatedDeliveryTime',
          'companyId',
          'departureTime',
        ],
      });

      if (!shipment) {
        return res.status(404).json({ error: 'Shipment not found' });
      }

      res.json({
        message: 'Public tracking retrieved',
        data: shipment,
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  static async updatePaymentStatus(req, res) {
    try {
      const result = await ShipmentService.updatePaymentStatus(
        req.params.id,
        req.body,
        req.user
      );

      res.json({
        message: 'Payment status updated',
        data: result,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }
}

module.exports = ShipmentController;
