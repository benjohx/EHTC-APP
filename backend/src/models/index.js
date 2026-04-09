const sequelize = require('../config/database');
const User = require('./User');
const Company = require('./Company');
const Branch = require('./Branch');
const Shipment = require('./Shipment');
const ShipmentItem = require('./ShipmentItem');
const ShipmentTracking = require('./ShipmentTracking');
const Payment = require('./Payment');
const ApiKey = require('./ApiKey');
const WebhookEvent = require('./WebhookEvent');

// Define associations
User.belongsTo(Company, { foreignKey: 'companyId', as: 'company' });
Company.hasMany(User, { foreignKey: 'companyId', as: 'users' });

User.belongsTo(Branch, { foreignKey: 'branchId', as: 'branch' });
Branch.hasMany(User, { foreignKey: 'branchId', as: 'users' });

Branch.belongsTo(Company, { foreignKey: 'companyId', as: 'company' });
Company.hasMany(Branch, { foreignKey: 'companyId', as: 'branches' });

Shipment.hasMany(ShipmentItem, { foreignKey: 'shipmentId', as: 'items' });
ShipmentItem.belongsTo(Shipment, { foreignKey: 'shipmentId' });

Shipment.hasMany(ShipmentTracking, { foreignKey: 'shipmentId', as: 'tracking' });
ShipmentTracking.belongsTo(Shipment, { foreignKey: 'shipmentId' });

Shipment.hasOne(Payment, { foreignKey: 'shipmentId', as: 'payment' });
Payment.belongsTo(Shipment, { foreignKey: 'shipmentId' });

Shipment.belongsTo(Company, { foreignKey: 'companyId', as: 'company' });
Company.hasMany(Shipment, { foreignKey: 'companyId', as: 'shipments' });

Shipment.belongsTo(Branch, { foreignKey: 'departmentBranchId', as: 'departmentBranch' });
Branch.hasMany(Shipment, { foreignKey: 'departmentBranchId', as: 'shipments' });

Shipment.belongsTo(User, { foreignKey: 'senderId', as: 'sender' });
Shipment.belongsTo(User, { foreignKey: 'transporterId', as: 'transporter' });
Shipment.belongsTo(User, { foreignKey: 'deliveredBy', as: 'deliveryOfficer' });

ApiKey.belongsTo(Company, { foreignKey: 'companyId', as: 'company' });
Company.hasMany(ApiKey, { foreignKey: 'companyId', as: 'apiKeys' });

WebhookEvent.belongsTo(Company, { foreignKey: 'companyId', as: 'company' });
Company.hasMany(WebhookEvent, { foreignKey: 'companyId', as: 'webhookEvents' });

WebhookEvent.belongsTo(Shipment, { foreignKey: 'shipmentId', as: 'shipment' });
Shipment.hasMany(WebhookEvent, { foreignKey: 'shipmentId', as: 'webhookEvents' });

module.exports = {
  sequelize,
  User,
  Company,
  Branch,
  Shipment,
  ShipmentItem,
  ShipmentTracking,
  Payment,
  ApiKey,
  WebhookEvent,
};
