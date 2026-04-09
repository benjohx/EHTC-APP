'use strict';

module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('WebhookEvents', {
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
      eventType: {
        type: Sequelize.ENUM(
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
        type: Sequelize.UUID,
        allowNull: true,
        references: { model: 'Shipments', key: 'id' },
        onUpdate: 'CASCADE',
        onDelete: 'SET NULL',
      },
      paymentId: {
        type: Sequelize.UUID,
        allowNull: true,
      },
      payload: {
        type: Sequelize.JSON,
        allowNull: false,
      },
      webhookUrl: {
        type: Sequelize.STRING,
        allowNull: true,
      },
      deliveryStatus: {
        type: Sequelize.ENUM('PENDING', 'DELIVERED', 'FAILED', 'RETRYING'),
        defaultValue: 'PENDING',
      },
      deliveryAttempts: {
        type: Sequelize.INTEGER,
        defaultValue: 0,
      },
      nextRetryAt: {
        type: Sequelize.DATE,
        allowNull: true,
      },
      lastError: {
        type: Sequelize.TEXT,
        allowNull: true,
      },
      deliveredAt: {
        type: Sequelize.DATE,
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

    await queryInterface.addIndex('WebhookEvents', ['companyId']);
    await queryInterface.addIndex('WebhookEvents', ['shipmentId']);
    await queryInterface.addIndex('WebhookEvents', ['eventType']);
    await queryInterface.addIndex('WebhookEvents', ['deliveryStatus']);
    await queryInterface.addIndex('WebhookEvents', ['createdAt']);
  },

  async down(queryInterface) {
    await queryInterface.dropTable('WebhookEvents');
  },
};
