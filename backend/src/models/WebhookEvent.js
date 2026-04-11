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
  },
  shipmentId: {
    type: DataTypes.UUID,
    allowNull: true,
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
  },
  updatedAt: {
    type: DataTypes.DATE,
    defaultValue: DataTypes.NOW,
  },
}, {
  indexes: [
    { fields: ['companyId'] },
    { fields: ['shipmentId'] },
    { fields: ['eventType'] },
    { fields: ['deliveryStatus'] },
    { fields: ['createdAt'] },
  ],
});

module.exports = WebhookEvent;
