const { Company, Branch, User, ApiKey } = require('../models');
const sequelize = require('../config/database');
const crypto = require('crypto');

class CompanyController {
  // Create company + optional admin user in one transaction
  static async createCompany(req, res) {
    const t = await sequelize.transaction();
    try {
      const company = await Company.create({
        name: req.body.name,
        registrationNumber: req.body.registrationNumber,
        email: req.body.email,
        phone: req.body.phone,
        country: req.body.country || 'RW',
        city: req.body.city,
        address: req.body.address,
        taxId: req.body.taxId,
        currency: req.body.currency || 'RWF',
        allowApiIntegration: req.body.allowApiIntegration || false,
        allowWebhooks: req.body.allowWebhooks || false,
      }, { transaction: t });

      let adminUser = null;

      // Create the company admin user if credentials are provided
      const { adminFirstName, adminLastName, adminEmail, adminPhone, adminPassword } = req.body;
      if (adminFirstName && adminEmail && adminPassword) {
        const existing = await User.findOne({ where: { email: adminEmail }, transaction: t });
        if (existing) {
          await t.rollback();
          return res.status(409).json({ error: `Email ${adminEmail} is already in use` });
        }

        adminUser = await User.create({
          firstName: adminFirstName,
          lastName: adminLastName || '',
          email: adminEmail,
          phone: adminPhone || null,
          password: adminPassword,
          role: 'COMPANY_ADMIN',
          status: 'ACTIVE',
          companyId: company.id,
        }, { transaction: t });
      }

      await t.commit();

      res.status(201).json({
        message: 'Company created successfully',
        data: {
          company,
          adminUser: adminUser
            ? { id: adminUser.id, firstName: adminUser.firstName, lastName: adminUser.lastName, email: adminUser.email, role: adminUser.role }
            : null,
        },
      });
    } catch (error) {
      await t.rollback();
      res.status(400).json({ error: error.message });
    }
  }

  // Get company
  static async getCompany(req, res) {
    try {
      const company = await Company.findByPk(req.params.id, {
        include: [
          {
            model: Branch,
            as: 'branches',
            attributes: ['id', 'name', 'code', 'city', 'status'],
          },
          {
            model: User,
            as: 'users',
            attributes: ['id', 'firstName', 'lastName', 'email', 'role', 'status'],
          },
        ],
      });

      if (!company) {
        return res.status(404).json({ error: 'Company not found' });
      }

      res.json({
        message: 'Company retrieved',
        data: company,
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  // List active companies (accessible to all authenticated users)
  static async listActiveCompanies(req, res) {
    try {
      const { count, rows } = await Company.findAndCountAll({
        where: { status: 'ACTIVE' },
        attributes: ['id', 'name', 'email', 'phone', 'address', 'city'],
        order: [['name', 'ASC']],
      });

      res.json({
        message: 'Active companies retrieved',
        data: { total: count, companies: rows },
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  // List companies
  static async listCompanies(req, res) {
    try {
      const limit = parseInt(req.query.limit) || 20;
      const offset = parseInt(req.query.offset) || 0;

      const { count, rows } = await Company.findAndCountAll({
        limit,
        offset,
        order: [['createdAt', 'DESC']],
      });

      res.json({
        message: 'Companies retrieved',
        data: {
          total: count,
          companies: rows,
          limit,
          offset,
        },
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  // Update company
  static async updateCompany(req, res) {
    try {
      const company = await Company.findByPk(req.params.id);
      if (!company) return res.status(404).json({ error: 'Company not found' });
      await company.update(req.body);
      res.json({ message: 'Company updated successfully', data: company });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // Set company status (SUPER_ADMIN only)
  static async setCompanyStatus(req, res) {
    try {
      const { status } = req.body;
      if (!['ACTIVE','INACTIVE','SUSPENDED'].includes(status)) {
        return res.status(422).json({ error: 'Invalid status' });
      }
      const company = await Company.findByPk(req.params.id);
      if (!company) return res.status(404).json({ error: 'Company not found' });
      await company.update({ status });
      res.json({ message: `Company ${status.toLowerCase()}`, data: company });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // Delete (suspend) company — SUPER_ADMIN only
  static async deleteCompany(req, res) {
    try {
      const company = await Company.findByPk(req.params.id);
      if (!company) return res.status(404).json({ error: 'Company not found' });
      // Soft delete: suspend all users and set company INACTIVE
      await User.update({ status: 'INACTIVE' }, { where: { companyId: company.id } });
      await company.update({ status: 'INACTIVE' });
      res.json({ message: 'Company deactivated' });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // Enable/Disable API Integration
  static async toggleApiIntegration(req, res) {
    try {
      const company = await Company.findByPk(req.params.id);

      if (!company) {
        return res.status(404).json({ error: 'Company not found' });
      }

      await company.update({
        allowApiIntegration: req.body.allowApiIntegration,
      });

      res.json({
        message: 'API integration setting updated',
        data: company,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // Enable/Disable Webhooks
  static async toggleWebhooks(req, res) {
    try {
      const company = await Company.findByPk(req.params.id);

      if (!company) {
        return res.status(404).json({ error: 'Company not found' });
      }

      await company.update({
        allowWebhooks: req.body.allowWebhooks,
      });

      res.json({
        message: 'Webhook setting updated',
        data: company,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // Generate API Key
  static async generateApiKey(req, res) {
    try {
      const company = await Company.findByPk(req.params.id);

      if (!company) {
        return res.status(404).json({ error: 'Company not found' });
      }

      // SUPER_ADMIN can always generate keys; others need API integration enabled
      if (!company.allowApiIntegration && req.user.role !== 'SUPER_ADMIN') {
        return res.status(403).json({
          error: 'API integration is not enabled for this company. Enable it first.',
        });
      }

      // Generate new API key
      const { key, keyHash, prefix } = ApiKey.generateKey();

      const apiKey = await ApiKey.create({
        companyId: company.id,
        name: req.body.name,
        keyHash,
        prefix,
        expiresAt: req.body.expiresAt,
        scopes: req.body.scopes || ['shipments:read', 'shipments:write'],
        allowedIps: req.body.allowedIps,
      });

      res.status(201).json({
        message: 'API Key generated successfully',
        data: {
          ...apiKey.toJSON(),
          key: key, // Only return full key once
        },
        warning: 'Save this key securely. You will not be able to see it again.',
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // List API Keys
  static async listApiKeys(req, res) {
    try {
      const company = await Company.findByPk(req.params.id);

      if (!company) {
        return res.status(404).json({ error: 'Company not found' });
      }

      const keys = await ApiKey.findAll({
        where: { companyId: company.id },
        attributes: {
          exclude: ['keyHash'],
        },
        order: [['createdAt', 'DESC']],
      });

      res.json({
        message: 'API Keys retrieved',
        data: keys,
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  // Revoke API Key
  static async revokeApiKey(req, res) {
    try {
      const apiKey = await ApiKey.findByPk(req.params.keyId);

      if (!apiKey) {
        return res.status(404).json({ error: 'API Key not found' });
      }

      await apiKey.update({ status: 'REVOKED' });

      res.json({
        message: 'API Key revoked',
        data: apiKey,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }
}

module.exports = CompanyController;
