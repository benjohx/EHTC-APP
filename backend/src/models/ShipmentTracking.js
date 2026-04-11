const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const ShipmentTracking = sequelize.define('ShipmentTracking', {
  id: {
    type: DataTypes.UUID,
    defaultValue: DataTypes.UUIDV4,
    primaryKey: true,
  },
  shipmentId: {
    type: DataTypes.UUID,
    allowNull: false,
  },
  status: {
    type: DataTypes.ENUM(
      'PENDING',
      'CONFIRMED',
      'DEPARTED',
      'IN_TRANSIT',
      'DELIVERED',
      'RETURNED',
      'CANCELLED'
    ),
    allowNull: false,
  },
  location: {
    type: DataTypes.STRING,
    allowNull: true,
  },
  latitude: {
    type: DataTypes.DECIMAL(10, 8),
    allowNull: true,
  },
  longitude: {
    type: DataTypes.DECIMAL(11, 8),
    allowNull: true,
  },
  description: {
    type: DataTypes.TEXT,
    allowNull: true,
  },
  updatedBy: {
    type: DataTypes.UUID,
    allowNull: true,
  },
  proofOfDelivery: {
    type: DataTypes.JSON,
    allowNull: true,
    comment: 'Signature image, photo, etc.',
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
    { fields: ['shipmentId'] },
    { fields: ['createdAt'] },
  ],
});

module.exports = ShipmentTracking;
