const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const ShipmentItem = sequelize.define('ShipmentItem', {
  id: {
    type: DataTypes.UUID,
    defaultValue: DataTypes.UUIDV4,
    primaryKey: true,
  },
  shipmentId: {
    type: DataTypes.UUID,
    allowNull: false,
  },
  commodity: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  description: {
    type: DataTypes.TEXT,
    allowNull: true,
  },
  quantity: {
    type: DataTypes.INTEGER,
    allowNull: false,
    defaultValue: 1,
  },
  unit: {
    type: DataTypes.STRING,
    allowNull: false,
    defaultValue: 'PIECE',
  },
  unitPrice: {
    type: DataTypes.DECIMAL(15, 2),
    allowNull: false,
  },
  totalPrice: {
    type: DataTypes.DECIMAL(15, 2),
    allowNull: false,
  },
  weight: {
    type: DataTypes.DECIMAL(10, 2),
    allowNull: true,
  },
  weightUnit: {
    type: DataTypes.ENUM('KG', 'LB', 'G'),
    defaultValue: 'KG',
  },
  dimensions: {
    type: DataTypes.JSON,
    allowNull: true,
    comment: 'Stored as JSON: {length, width, height, unit}',
  },
  currency: {
    type: DataTypes.STRING,
    defaultValue: 'RWF',
  },
  createdAt: {
    type: DataTypes.DATE,
    defaultValue: DataTypes.NOW,
  },
  updatedAt: {
    type: DataTypes.DATE,
    defaultValue: DataTypes.NOW,
  },
});

module.exports = ShipmentItem;
