'use strict';

module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('Shipments', {
      id: {
        type: Sequelize.UUID,
        defaultValue: Sequelize.UUIDV4,
        primaryKey: true,
      },
      trackingNumber: {
        type: Sequelize.STRING,
        unique: true,
        allowNull: false,
      },
      senderId: {
        type: Sequelize.UUID,
        allowNull: false,
        references: { model: 'Users', key: 'id' },
        onUpdate: 'CASCADE',
        onDelete: 'RESTRICT',
      },
      senderType: {
        type: Sequelize.ENUM('BRANCH', 'INDEPENDENT_USER'),
        allowNull: false,
      },
      senderName: {
        type: Sequelize.STRING,
        allowNull: false,
      },
      senderEmail: {
        type: Sequelize.STRING,
        allowNull: true,
      },
      senderPhone: {
        type: Sequelize.STRING,
        allowNull: true,
      },
      senderAddress: {
        type: Sequelize.TEXT,
        allowNull: true,
      },
      receiverName: {
        type: Sequelize.STRING,
        allowNull: false,
      },
      receiverEmail: {
        type: Sequelize.STRING,
        allowNull: true,
      },
      receiverPhone: {
        type: Sequelize.STRING,
        allowNull: false,
      },
      receiverAddress: {
        type: Sequelize.TEXT,
        allowNull: false,
      },
      receiverCity: {
        type: Sequelize.STRING,
        allowNull: true,
      },
      status: {
        type: Sequelize.ENUM(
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
        type: Sequelize.ENUM('LOW', 'NORMAL', 'HIGH', 'URGENT'),
        defaultValue: 'NORMAL',
      },
      totalWeight: {
        type: Sequelize.DECIMAL(10, 2),
        allowNull: true,
      },
      weightUnit: {
        type: Sequelize.ENUM('KG', 'LB', 'G'),
        defaultValue: 'KG',
      },
      totalAmount: {
        type: Sequelize.DECIMAL(15, 2),
        allowNull: false,
        defaultValue: 0,
      },
      currency: {
        type: Sequelize.STRING,
        defaultValue: 'RWF',
      },
      companyId: {
        type: Sequelize.UUID,
        allowNull: true,
        references: { model: 'Companies', key: 'id' },
        onUpdate: 'CASCADE',
        onDelete: 'SET NULL',
      },
      departmentBranchId: {
        type: Sequelize.UUID,
        allowNull: true,
        references: { model: 'Branches', key: 'id' },
        onUpdate: 'CASCADE',
        onDelete: 'SET NULL',
      },
      transporterId: {
        type: Sequelize.UUID,
        allowNull: true,
        references: { model: 'Users', key: 'id' },
        onUpdate: 'CASCADE',
        onDelete: 'SET NULL',
      },
      vehicleId: {
        type: Sequelize.UUID,
        allowNull: true,
      },
      deliveryType: {
        type: Sequelize.ENUM('FULL', 'PARTIAL', 'REJECT', 'PENDING'),
        defaultValue: 'PENDING',
      },
      deliveryNotes: {
        type: Sequelize.TEXT,
        allowNull: true,
      },
      deliveredAt: {
        type: Sequelize.DATE,
        allowNull: true,
      },
      deliveredBy: {
        type: Sequelize.UUID,
        allowNull: true,
        references: { model: 'Users', key: 'id' },
        onUpdate: 'CASCADE',
        onDelete: 'SET NULL',
      },
      departureTime: {
        type: Sequelize.DATE,
        allowNull: true,
      },
      estimatedDeliveryTime: {
        type: Sequelize.DATE,
        allowNull: true,
      },
      canBeEdited: {
        type: Sequelize.BOOLEAN,
        defaultValue: true,
      },
      insuranceAmount: {
        type: Sequelize.DECIMAL(15, 2),
        allowNull: true,
      },
      references: {
        type: Sequelize.STRING,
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

    await queryInterface.addIndex('Shipments', ['trackingNumber']);
    await queryInterface.addIndex('Shipments', ['status']);
    await queryInterface.addIndex('Shipments', ['companyId']);
    await queryInterface.addIndex('Shipments', ['senderId']);
    await queryInterface.addIndex('Shipments', ['createdAt']);
  },

  async down(queryInterface) {
    await queryInterface.dropTable('Shipments');
  },
};
