'use strict';

module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('Payments', {
      id: {
        type: Sequelize.UUID,
        defaultValue: Sequelize.UUIDV4,
        primaryKey: true,
      },
      shipmentId: {
        type: Sequelize.UUID,
        allowNull: false,
        references: { model: 'Shipments', key: 'id' },
        onUpdate: 'CASCADE',
        onDelete: 'CASCADE',
      },
      amount: {
        type: Sequelize.DECIMAL(15, 2),
        allowNull: false,
      },
      currency: {
        type: Sequelize.STRING,
        defaultValue: 'RWF',
      },
      status: {
        type: Sequelize.ENUM('PENDING', 'COMPLETED', 'FAILED', 'REFUNDED'),
        defaultValue: 'PENDING',
      },
      paymentMethod: {
        type: Sequelize.ENUM('CASH', 'BANK_TRANSFER', 'MOBILE_MONEY', 'CARD', 'OTHER'),
        allowNull: false,
      },
      transactionReference: {
        type: Sequelize.STRING,
        unique: true,
        allowNull: true,
      },
      paidBy: {
        type: Sequelize.UUID,
        allowNull: true,
        references: { model: 'Users', key: 'id' },
        onUpdate: 'CASCADE',
        onDelete: 'SET NULL',
      },
      paidAt: {
        type: Sequelize.DATE,
        allowNull: true,
      },
      dueDate: {
        type: Sequelize.DATE,
        allowNull: true,
      },
      notes: {
        type: Sequelize.TEXT,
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

    await queryInterface.addIndex('Payments', ['shipmentId']);
    await queryInterface.addIndex('Payments', ['status']);
  },

  async down(queryInterface) {
    await queryInterface.dropTable('Payments');
  },
};
