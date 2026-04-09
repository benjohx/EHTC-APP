const express = require('express');
const router = express.Router();
const { WebhookEvent } = require('../models');
const { verifySignature } = require('../utils/webhook');
const { authenticate, authorize } = require('../middleware/auth');

// Webhook verification and listing (Admin only)
router.get(
  '/:companyId',
  authenticate,
  authorize('SUPER_ADMIN', 'COMPANY_ADMIN'),
  async (req, res) => {
    try {
      const limit = parseInt(req.query.limit) || 20;
      const offset = parseInt(req.query.offset) || 0;

      const { count, rows } = await WebhookEvent.findAndCountAll({
        where: { companyId: req.params.companyId },
        order: [['createdAt', 'DESC']],
        limit,
        offset,
      });

      res.json({
        message: 'Webhook events retrieved',
        data: {
          total: count,
          events: rows,
          limit,
          offset,
        },
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }
);

// Get webhook event details
router.get(
  '/event/:id',
  authenticate,
  authorize('SUPER_ADMIN', 'COMPANY_ADMIN'),
  async (req, res) => {
    try {
      const event = await WebhookEvent.findByPk(req.params.id);

      if (!event) {
        return res.status(404).json({ error: 'Webhook event not found' });
      }

      res.json({
        message: 'Webhook event retrieved',
        data: event,
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }
);

// Retry webhook delivery
router.post(
  '/event/:id/retry',
  authenticate,
  authorize('SUPER_ADMIN', 'COMPANY_ADMIN'),
  async (req, res) => {
    try {
      const event = await WebhookEvent.findByPk(req.params.id);

      if (!event) {
        return res.status(404).json({ error: 'Webhook event not found' });
      }

      const { processWebhookDelivery } = require('../utils/webhook');

      // Reset for retry
      await event.update({
        deliveryStatus: 'PENDING',
        deliveryAttempts: 0,
        lastError: null,
      });

      // Trigger async retry
      processWebhookDelivery(event, req.body.webhookUrl || event.webhookUrl)
        .catch(error => console.error('Retry failed:', error));

      res.json({
        message: 'Webhook retry initiated',
        data: event,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }
);

module.exports = router;
