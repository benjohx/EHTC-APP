const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const WebhookEvent = sequelize.define('WebhookEvent', {
  id: {
    type: DataTypes.UUID,
    defaultValue: DataTypes.UUIDV4,
    primaryKey: true,
  },
  companyId: {
    type: DataTypes.UUID,
    allowNull: false,
    index: true,
  },
  eventType: {
    type: DataTypes.ENUM(
      'shipment.created',
      'shipment.confirmed',
      'shipment.dispatched',
      'shipment.in_transit',
      'shipment.delivered',
      'shipment.returned',
      'shipment.cancelled',
      'payment.created',
      'payment.updated',
      'payment.failed'
    ),
    allowNull: false,
    index: true,
  },
  shipmentId: {
    type: DataTypes.UUID,
    allowNull: true,
    index: true,
  },
  paymentId: {
    type: DataTypes.UUID,
    allowNull: true,
  },
  payload: {
    type: DataTypes.JSON,
    allowNull: false,
    comment: 'Complete event data',
  },
  webhookUrl: {
    type: DataTypes.STRING,
    allowNull: true,
  },
  deliveryStatus: {
    type: DataTypes.ENUM('PENDING', 'DELIVERED', 'FAILED', 'RETRYING'),
    defaultValue: 'PENDING',
    index: true,
  },
  deliveryAttempts: {
    type: DataTypes.INTEGER,
    defaultValue: 0,
  },
  nextRetryAt: {
    type: DataTypes.DATE,
    allowNull: true,
  },
  lastError: {
    type: DataTypes.TEXT,
    allowNull: true,
  },
  deliveredAt: {
    type: DataTypes.DATE,
    allowNull: true,
  },
  createdAt: {
    type: DataTypes.DATE,
    defaultValue: DataTypes.NOW,
    index: true,
  },
  updatedAt: {
    type: DataTypes.DATE,
    defaultValue: DataTypes.NOW,
  },
});

module.exports = WebhookEvent;
