const { DataTypes } = require('sequelize');
const crypto = require('crypto');
const sequelize = require('../config/database');

const ApiKey = sequelize.define('ApiKey', {
  id: {
    type: DataTypes.UUID,
    defaultValue: DataTypes.UUIDV4,
    primaryKey: true,
  },
  companyId: {
    type: DataTypes.UUID,
    allowNull: false,
  },
  name: {
    type: DataTypes.STRING,
    allowNull: false,
  },
  keyHash: {
    type: DataTypes.STRING,
    allowNull: false,
    unique: 'api_keys_key_hash_unique',
    comment: 'SHA256 hash of the actual API key',
  },
  prefix: {
    type: DataTypes.STRING,
    allowNull: false,
    comment: 'First 8 characters of the key for display',
  },
  status: {
    type: DataTypes.ENUM('ACTIVE', 'REVOKED', 'EXPIRED'),
    defaultValue: 'ACTIVE',
  },
  expiresAt: {
    type: DataTypes.DATE,
    allowNull: true,
  },
  lastUsedAt: {
    type: DataTypes.DATE,
    allowNull: true,
  },
  scopes: {
    type: DataTypes.JSON,
    defaultValue: ['shipments:read', 'shipments:write'],
    comment: 'Array of permission scopes',
  },
  allowedIps: {
    type: DataTypes.JSON,
    allowNull: true,
    comment: 'Array of IP addresses that can use this key, null = all IPs',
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
    { fields: ['status'] },
  ],
});

// Generate an API key
ApiKey.generateKey = () => {
  const key = `lsp_${crypto.randomBytes(32).toString('hex')}`;
  const keyHash = crypto.createHash('sha256').update(key).digest('hex');
  const prefix = key.substring(0, 8);
  return { key, keyHash, prefix };
};

// Verify an API key
ApiKey.verifyKey = (apiKey) => {
  const keyHash = crypto.createHash('sha256').update(apiKey).digest('hex');
  return keyHash;
};

module.exports = ApiKey;
