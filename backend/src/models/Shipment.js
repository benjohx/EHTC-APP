const { DataTypes } = require('sequelize');
const sequelize = require('../config/database');

const Shipment = sequelize.define('Shipment', {
  id: {
    type: DataTypes.UUID,
    defaultValue: DataTypes.UUIDV4,
    primaryKey: true,
  },
  trackingNumber: {
    type: DataTypes.STRING,
    unique: 'shipments_tracking_number_unique',
    allowNull: false,
  },
  // Sender information (nullable for API-key-created shipments)
  senderId: {
    type: DataTypes.UUID,
    allowNull: true,
  },
  senderType: {
    type: DataTypes.ENUM('BRANCH', 'INDEPENDENT_USER'),
    allowNull: false,
  },
  // Sender details (denormalized for quick access)
  senderName: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  senderEmail: {
    type: DataTypes.STRING,
    allowNull: true,
  },
  senderPhone: {
    type: DataTypes.STRING,
    allowNull: true,
  },
  senderAddress: {
    type: DataTypes.TEXT,
    allowNull: true,
  },

  // Receiver information
  receiverName: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  receiverEmail: {
    type: DataTypes.STRING,
    allowNull: true,
  },
  receiverPhone: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  receiverAddress: {
    type: DataTypes.TEXT,
    allowNull: false,
  },
  receiverCity: {
    type: DataTypes.STRING,
    allowNull: true,
  },

  // Shipment details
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
    defaultValue: 'PENDING',
  },
  priority: {
    type: DataTypes.ENUM('LOW', 'NORMAL', 'HIGH', 'URGENT'),
    defaultValue: 'NORMAL',
  },
  totalWeight: {
    type: DataTypes.DECIMAL(10, 2),
    allowNull: true,
  },
  weightUnit: {
    type: DataTypes.ENUM('KG', 'LB', 'G'),
    defaultValue: 'KG',
  },
  totalAmount: {
    type: DataTypes.DECIMAL(15, 2),
    allowNull: false,
    defaultValue: 0,
  },
  currency: {
    type: DataTypes.STRING,
    defaultValue: 'RWF',
  },

  // Company & Branch
  companyId: {
    type: DataTypes.UUID,
    allowNull: true,
  },
  departmentBranchId: {
    type: DataTypes.UUID,
    allowNull: true,
  },

  // Transporter Assignment
  transporterId: {
    type: DataTypes.UUID,
    allowNull: true,
  },
  vehicleId: {
    type: DataTypes.UUID,
    allowNull: true,
  },

  // Delivery information
  deliveryType: {
    type: DataTypes.ENUM('FULL', 'PARTIAL', 'REJECT', 'PENDING'),
    defaultValue: 'PENDING',
  },
  deliveryNotes: {
    type: DataTypes.TEXT,
    allowNull: true,
  },
  deliveredAt: {
    type: DataTypes.DATE,
    allowNull: true,
  },
  deliveredBy: {
    type: DataTypes.UUID,
    allowNull: true,
  },

  // Timeline
  createdAt: {
    type: DataTypes.DATE,
    defaultValue: DataTypes.NOW,
  },
  departureTime: {
    type: DataTypes.DATE,
    allowNull: true,
  },
  estimatedDeliveryTime: {
    type: DataTypes.DATE,
    allowNull: true,
  },
  updatedAt: {
    type: DataTypes.DATE,
    defaultValue: DataTypes.NOW,
  },

  // Additional metadata
  canBeEdited: {
    type: DataTypes.BOOLEAN,
    defaultValue: true,
  },
  insuranceAmount: {
    type: DataTypes.DECIMAL(15, 2),
    allowNull: true,
  },
  references: {
    type: DataTypes.STRING,
    allowNull: true,
  },
}, {
  indexes: [
    { fields: ['status'] },
    { fields: ['companyId'] },
    { fields: ['senderId'] },
    { fields: ['transporterId'] },
    { fields: ['createdAt'] },
  ],
});

module.exports = Shipment;
