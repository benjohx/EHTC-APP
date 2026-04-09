'use strict';

module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('ShipmentItems', {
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
      commodity: {
        type: Sequelize.STRING,
        allowNull: false,
      },
      description: {
        type: Sequelize.TEXT,
        allowNull: true,
      },
      quantity: {
        type: Sequelize.INTEGER,
        allowNull: false,
        defaultValue: 1,
      },
      unit: {
        type: Sequelize.STRING,
        allowNull: false,
        defaultValue: 'PIECE',
      },
      unitPrice: {
        type: Sequelize.DECIMAL(15, 2),
        allowNull: false,
      },
      totalPrice: {
        type: Sequelize.DECIMAL(15, 2),
        allowNull: false,
      },
      weight: {
        type: Sequelize.DECIMAL(10, 2),
        allowNull: true,
      },
      weightUnit: {
        type: Sequelize.ENUM('KG', 'LB', 'G'),
        defaultValue: 'KG',
      },
      dimensions: {
        type: Sequelize.JSON,
        allowNull: true,
      },
      currency: {
        type: Sequelize.STRING,
        defaultValue: 'RWF',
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

    await queryInterface.addIndex('ShipmentItems', ['shipmentId']);
  },

  async down(queryInterface) {
    await queryInterface.dropTable('ShipmentItems');
  },
};
