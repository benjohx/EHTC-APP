const { Branch, Company, User } = require('../models');

class BranchController {
  // Create branch
  static async createBranch(req, res) {
    try {
      // Company admin can only create branches for their own company
      if (req.user.role === 'COMPANY_ADMIN' && req.params.companyId !== req.user.companyId) {
        return res.status(403).json({ error: 'Access denied' });
      }

      const company = await Company.findByPk(req.params.companyId);

      if (!company) {
        return res.status(404).json({ error: 'Company not found' });
      }

      const branch = await Branch.create({
        companyId: req.params.companyId,
        name: req.body.name,
        code: req.body.code,
        email: req.body.email,
        phone: req.body.phone,
        address: req.body.address,
        city: req.body.city,
        country: req.body.country || 'RW',
        latitude: req.body.latitude,
        longitude: req.body.longitude,
        manager: req.body.manager,
      });

      res.status(201).json({
        message: 'Branch created successfully',
        data: branch,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // Get branch
  static async getBranch(req, res) {
    try {
      const branch = await Branch.findByPk(req.params.id, {
        include: [
          {
            model: Company,
            as: 'company',
            attributes: ['id', 'name', 'status'],
          },
          {
            model: User,
            as: 'users',
            attributes: ['id', 'firstName', 'lastName', 'email', 'role'],
          },
        ],
      });

      if (!branch) {
        return res.status(404).json({ error: 'Branch not found' });
      }

      // Company admin can only view their own company's branches
      if (req.user.role === 'COMPANY_ADMIN' && branch.companyId !== req.user.companyId) {
        return res.status(403).json({ error: 'Access denied' });
      }

      res.json({
        message: 'Branch retrieved',
        data: branch,
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  // List branches by company
  static async listBranches(req, res) {
    try {
      const companyId = req.params.companyId;

      // Company admin can only list their own company's branches
      if (req.user.role === 'COMPANY_ADMIN' && companyId !== req.user.companyId) {
        return res.status(403).json({ error: 'Access denied' });
      }

      const limit = parseInt(req.query.limit) || 20;
      const offset = parseInt(req.query.offset) || 0;

      const { count, rows } = await Branch.findAndCountAll({
        where: { companyId },
        limit,
        offset,
        order: [['createdAt', 'DESC']],
      });

      res.json({
        message: 'Branches retrieved',
        data: {
          total: count,
          branches: rows,
          limit,
          offset,
        },
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  // Update branch
  static async updateBranch(req, res) {
    try {
      const branch = await Branch.findByPk(req.params.id);

      if (!branch) {
        return res.status(404).json({ error: 'Branch not found' });
      }

      // Company admin can only update their own company's branches
      if (req.user.role === 'COMPANY_ADMIN' && branch.companyId !== req.user.companyId) {
        return res.status(403).json({ error: 'Access denied' });
      }

      // Never allow companyId to change — a branch cannot be moved between companies.
      const { companyId: _ignored, ...safeUpdates } = req.body;
      await branch.update(safeUpdates);

      res.json({
        message: 'Branch updated successfully',
        data: branch,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // Delete branch (soft delete via status)
  static async deleteBranch(req, res) {
    try {
      const branch = await Branch.findByPk(req.params.id);

      if (!branch) {
        return res.status(404).json({ error: 'Branch not found' });
      }

      // Company admin can only delete their own company's branches
      if (req.user.role === 'COMPANY_ADMIN' && branch.companyId !== req.user.companyId) {
        return res.status(403).json({ error: 'Access denied' });
      }

      await branch.update({ status: 'INACTIVE' });

      res.json({
        message: 'Branch deleted successfully',
        data: branch,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  // Update branch status
  static async updateBranchStatus(req, res) {
    try {
      const branch = await Branch.findByPk(req.params.id);

      if (!branch) {
        return res.status(404).json({ error: 'Branch not found' });
      }

      // Company admin can only update their own company's branches
      if (req.user.role === 'COMPANY_ADMIN' && branch.companyId !== req.user.companyId) {
        return res.status(403).json({ error: 'Access denied' });
      }

      const { status } = req.body;
      if (!['ACTIVE', 'INACTIVE'].includes(status)) {
        return res.status(400).json({ error: 'Invalid status. Must be ACTIVE or INACTIVE' });
      }

      await branch.update({ status });

      res.json({
        message: 'Branch status updated',
        data: branch,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }
}

module.exports = BranchController;
