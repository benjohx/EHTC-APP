'use strict';

module.exports = {
  async up(queryInterface) {
    await queryInterface.sequelize.query(`
      ALTER TABLE Users
      MODIFY COLUMN role ENUM(
        'SUPER_ADMIN',
        'COMPANY_ADMIN',
        'DISPATCH_AGENT',
        'RECOVERY_OFFICER',
        'COMPANY_AGENT',
        'INDEPENDENT_USER',
        'TRANSPORTER'
      ) NOT NULL DEFAULT 'INDEPENDENT_USER'
    `);
  },

  async down(queryInterface) {
    await queryInterface.sequelize.query(`
      ALTER TABLE Users
      MODIFY COLUMN role ENUM(
        'SUPER_ADMIN',
        'COMPANY_ADMIN',
        'DISPATCH_AGENT',
        'RECOVERY_OFFICER',
        'COMPANY_AGENT',
        'INDEPENDENT_USER'
      ) NOT NULL DEFAULT 'INDEPENDENT_USER'
    `);
  },
};
