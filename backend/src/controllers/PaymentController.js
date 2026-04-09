const { Payment, Shipment } = require('../models');
const { triggerShipmentWebhooks } = require('../utils/webhook');

class PaymentController {
  // Create payment
  static async createPayment(req, res) {
    try {
      const shipment = await Shipment.findByPk(req.body.shipmentId);

      if (!shipment) {
        return res.status(404).json({ error: 'Shipment not found' });
      }

      if (req.user.role === 'INDEPENDENT_USER' && shipment.senderId !== req.user.id) {
        return res.status(403).json({ error: 'Access denied' });
      }

      const payment = await Payment.create({
        shipmentId: req.body.shipmentId,
        amount: req.body.amount || shipment.totalAmount,
        currency: req.body.currency || 'RWF',
        paymentMethod: req.body.paymentMethod,
        status: 'PENDING',
        dueDate: req.body.dueDate,
        notes: req.body.notes,
      });

      res.status(201).json({
        message: 'Payment created successfully',
        data: payment,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // Get payment
  static async getPayment(req, res) {
    try {
      const payment = await Payment.findByPk(req.params.id, {
        include: {
          model: Shipment,
          attributes: ['id', 'trackingNumber', 'status', 'totalAmount', 'companyId', 'senderId'],
        },
      });

      if (!payment) {
        return res.status(404).json({ error: 'Payment not found' });
      }

      if (['COMPANY_ADMIN', 'DISPATCH_AGENT', 'RECOVERY_OFFICER'].includes(req.user.role) && payment.Shipment?.companyId !== req.user.companyId) {
        return res.status(403).json({ error: 'Access denied' });
      }

      if (req.user.role === 'INDEPENDENT_USER' && payment.Shipment?.senderId !== req.user.id) {
        return res.status(403).json({ error: 'Access denied' });
      }

      res.json({
        message: 'Payment retrieved',
        data: payment,
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  // Get shipment payment
  static async getShipmentPayment(req, res) {
    try {
      const shipment = await Shipment.findByPk(req.params.shipmentId);
      if (!shipment) {
        return res.status(404).json({ error: 'Shipment not found' });
      }

      if (['COMPANY_ADMIN', 'DISPATCH_AGENT', 'RECOVERY_OFFICER'].includes(req.user.role) && shipment.companyId !== req.user.companyId) {
        return res.status(403).json({ error: 'Access denied' });
      }

      if (req.user.role === 'INDEPENDENT_USER' && shipment.senderId !== req.user.id) {
        return res.status(403).json({ error: 'Access denied' });
      }

      const payment = await Payment.findOne({
        where: { shipmentId: req.params.shipmentId },
      });

      if (!payment) {
        return res.status(404).json({ error: 'Payment not found' });
      }

      res.json({
        message: 'Payment retrieved',
        data: payment,
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  // List payments with filters
  static async listPayments(req, res) {
    try {
      const where = {};

      if (req.query.status) {
        where.status = req.query.status;
      }
      if (req.query.shipmentId) {
        where.shipmentId = req.query.shipmentId;
      }
      if (req.query.paymentMethod) {
        where.paymentMethod = req.query.paymentMethod;
      }

      const limit = parseInt(req.query.limit) || 20;
      const offset = parseInt(req.query.offset) || 0;

      const includeShipment= {
        model: Shipment,
        attributes: ['id', 'trackingNumber', 'status'],
      };

      if (['COMPANY_ADMIN', 'DISPATCH_AGENT', 'RECOVERY_OFFICER'].includes(req.user.role) && req.user.companyId) {
        includeShipment.where = { companyId: req.user.companyId };
      } else if (req.user.role === 'INDEPENDENT_USER') {
        includeShipment.where = { senderId: req.user.id };
      }

      const { count, rows } = await Payment.findAndCountAll({
        where,
        include: includeShipment,
        order: [['createdAt', 'DESC']],
        limit,
        offset,
      });

      res.json({
        message: 'Payments retrieved',
        data: {
          total: count,
          payments: rows,
          limit,
          offset,
        },
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  // Mark payment as completed
  static async completePayment(req, res) {
    try {
      const payment = await Payment.findByPk(req.params.id, {
        include: {
          model: Shipment,
          attributes: ['id', 'senderId'],
        },
      });

      if (!payment) {
        return res.status(404).json({ error: 'Payment not found' });
      }

      if (req.user.role === 'INDEPENDENT_USER' && payment.Shipment?.senderId !== req.user.id) {
        return res.status(403).json({ error: 'Access denied' });
      }

      const now = new Date();
      await payment.update({
        status: 'COMPLETED',
        paidAt: now,
        paidBy: req.user.id,
        transactionReference: req.body.transactionReference,
      });

      // Trigger payment webhook
      const shipment = await Shipment.findByPk(payment.shipmentId);
      if (shipment && shipment.companyId) {
        await triggerShipmentWebhooks(
          shipment.companyId,
          'payment.updated',
          shipment
        );
      }

      res.json({
        message: 'Payment completed',
        data: payment,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // Mark payment as failed
  static async failPayment(req, res) {
    try {
      const payment = await Payment.findByPk(req.params.id, {
        include: {
          model: Shipment,
          attributes: ['companyId'],
        },
      });

      if (!payment) {
        return res.status(404).json({ error: 'Payment not found' });
      }

      if (req.user.role === 'RECOVERY_OFFICER' && payment.Shipment?.companyId !== req.user.companyId) {
        return res.status(403).json({ error: 'Access denied' });
      }

      await payment.update({
        status: 'FAILED',
        notes: req.body.reason || 'Payment failed',
      });

      res.json({
        message: 'Payment marked as failed',
        data: payment,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // Refund payment
  static async refundPayment(req, res) {
    try {
      const payment = await Payment.findByPk(req.params.id);

      if (!payment) {
        return res.status(404).json({ error: 'Payment not found' });
      }

      if (payment.status !== 'COMPLETED') {
        return res.status(400).json({ 
          error: 'Only completed payments can be refunded' 
        });
      }

      await payment.update({
        status: 'REFUNDED',
        notes: req.body.reason || 'Refunded',
      });

      res.json({
        message: 'Payment refunded',
        data: payment,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // Get payment statistics by company
  static async getPaymentStats(req, res) {
    try {
      const { companyId } = req.params;

      const stats = await Payment.findAll({
        attributes: [
          'status',
          [require('sequelize').fn('COUNT', require('sequelize').col('id')), 'count'],
          [require('sequelize').fn('SUM', require('sequelize').col('amount')), 'total'],
        ],
        include: {
          model: Shipment,
          attributes: [],
          where: { companyId },
          required: true,
        },
        group: ['status'],
        raw: true,
      });

      res.json({
        message: 'Payment statistics retrieved',
        data: stats,
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }
}

module.exports = PaymentController;
