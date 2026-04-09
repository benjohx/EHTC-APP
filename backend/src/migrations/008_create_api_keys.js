'use strict';

module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('ApiKeys', {
      id: {
        type: Sequelize.UUID,
        defaultValue: Sequelize.UUIDV4,
        primaryKey: true,
      },
      companyId: {
        type: Sequelize.UUID,
        allowNull: false,
        references: { model: 'Companies', key: 'id' },
        onUpdate: 'CASCADE',
        onDelete: 'CASCADE',
      },
      name: {
        type: Sequelize.STRING,
        allowNull: false,
      },
      keyHash: {
        type: Sequelize.STRING,
        allowNull: false,
        unique: true,
      },
      prefix: {
        type: Sequelize.STRING,
        allowNull: false,
      },
      status: {
        type: Sequelize.ENUM('ACTIVE', 'REVOKED', 'EXPIRED'),
        defaultValue: 'ACTIVE',
      },
      expiresAt: {
        type: Sequelize.DATE,
        allowNull: true,
      },
      lastUsedAt: {
        type: Sequelize.DATE,
        allowNull: true,
      },
      scopes: {
        type: Sequelize.JSON,
        defaultValue: ['shipments:read', 'shipments:write'],
      },
      allowedIps: {
        type: Sequelize.JSON,
        allowNull: true,
      },
      createdAt: {
        type: Sequelize.DATE,
        allowNull: false,
      },
      updatedAt: {
        type: Sequelize.DATE,
        allowNull: false,
      },
    });

    await queryInterface.addIndex('ApiKeys', ['companyId']);
    await queryInterface.addIndex('ApiKeys', ['keyHash']);
    await queryInterface.addIndex('ApiKeys', ['status']);
  },

  async down(queryInterface) {
    await queryInterface.dropTable('ApiKeys');
  },
};
