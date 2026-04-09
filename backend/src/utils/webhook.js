const crypto = require('crypto');
const axios = require('axios');
const { WebhookEvent } = require('../models');
require('dotenv').config();

if (!process.env.WEBHOOK_SECRET) throw new Error('WEBHOOK_SECRET environment variable is required');
const WEBHOOK_SECRET = process.env.WEBHOOK_SECRET;
const MAX_RETRIES = 5;
const RETRY_DELAYS = [60000, 300000, 900000, 3600000, 86400000]; // 1min, 5min, 15min, 1hr, 24hr

// Generate webhook signature
const generateSignature = (payload, secret = WEBHOOK_SECRET) => {
  const timestamp = Math.floor(Date.now() / 1000);
  const data = `${timestamp}.${JSON.stringify(payload)}`;
  const signature = crypto
    .createHmac('sha256', secret)
    .update(data)
    .digest('hex');
  
  return {
    signature: `sha256=${signature}`,
    timestamp,
    data,
  };
};

// Verify webhook signature
const verifySignature = (signature, timestamp, payload, secret = WEBHOOK_SECRET) => {
  const data = `${timestamp}.${JSON.stringify(payload)}`;
  const expectedSignature = crypto
    .createHmac('sha256', secret)
    .update(data)
    .digest('hex');
  
  return signature === `sha256=${expectedSignature}`;
};

// Create webhook event
const createWebhookEvent = async (companyId, eventType, payload, shipmentId = null) => {
  try {
    const event = await WebhookEvent.create({
      companyId,
      eventType,
      payload,
      shipmentId,
      deliveryStatus: 'PENDING',
    });

    return event;
  } catch (error) {
    console.error('Failed to create webhook event:', error);
    throw error;
  }
};

// Dispatch webhook to endpoint
const dispatchWebhook = async (webhookEvent, webhookUrl) => {
  try {
    const { signature, timestamp } = generateSignature(webhookEvent.payload);

    const response = await axios.post(webhookUrl, webhookEvent.payload, {
      headers: {
        'X-Webhook-Signature': signature,
        'X-Webhook-Timestamp': timestamp,
        'X-Webhook-Event': webhookEvent.eventType,
        'X-Event-ID': webhookEvent.id,
        'Content-Type': 'application/json',
      },
      timeout: process.env.WEBHOOK_TIMEOUT || 5000,
    });

    return response.status === 200 || response.status === 201;
  } catch (error) {
    throw error;
  }
};

// Process webhook delivery with retries
const processWebhookDelivery = async (webhookEvent, webhookUrl) => {
  let lastError = null;

  for (let attempt = 0; attempt < MAX_RETRIES; attempt++) {
    try {
      const success = await dispatchWebhook(webhookEvent, webhookUrl);
      
      if (success) {
        await webhookEvent.update({
          deliveryStatus: 'DELIVERED',
          deliveredAt: new Date(),
          deliveryAttempts: attempt + 1,
          lastError: null,
        });
        return true;
      }
    } catch (error) {
      lastError = error.message;
      
      await webhookEvent.update({
        deliveryStatus: 'RETRYING',
        deliveryAttempts: attempt + 1,
        lastError: error.message,
        nextRetryAt: new Date(Date.now() + RETRY_DELAYS[attempt]),
      });

      if (attempt < MAX_RETRIES - 1) {
        // Wait before retrying
        await new Promise(resolve => 
          setTimeout(resolve, RETRY_DELAYS[attempt])
        );
      }
    }
  }

  // All retries failed
  await webhookEvent.update({
    deliveryStatus: 'FAILED',
    lastError: lastError,
  });

  return false;
};

// Trigger webhook events for shipment status changes
const triggerShipmentWebhooks = async (
  companyId,
  eventType,
  shipment,
  webhookUrl = null
) => {
  try {
    const payload = {
      id: shipment.id,
      trackingNumber: shipment.trackingNumber,
      status: shipment.status,
      sender: {
        name: shipment.senderName,
        email: shipment.senderEmail,
        phone: shipment.senderPhone,
      },
      receiver: {
        name: shipment.receiverName,
        email: shipment.receiverEmail,
        phone: shipment.receiverPhone,
      },
      totalAmount: shipment.totalAmount,
      currency: shipment.currency,
      timestamp: new Date().toISOString(),
    };

    const event = await createWebhookEvent(
      companyId,
      eventType,
      payload,
      shipment.id
    );

    if (webhookUrl) {
      // Async dispatch
      processWebhookDelivery(event, webhookUrl).catch(error => {
        console.error(`Failed to dispatch webhook: ${error.message}`);
      });
    }

    return event;
  } catch (error) {
    console.error('Failed to trigger shipment webhook:', error);
    throw error;
  }
};

module.exports = {
  generateSignature,
  verifySignature,
  createWebhookEvent,
  dispatchWebhook,
  processWebhookDelivery,
  triggerShipmentWebhooks,
};
