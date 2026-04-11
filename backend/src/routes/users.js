const express = require('express');
const router = express.Router();
const { Op } = require('sequelize');
const User = require('../models/User');
const { Company } = require('../models');
const { authenticate, authorize } = require('../middleware/auth');
const { validate, authSchemas } = require('../middleware/validate');
const Joi = require('joi');

const SAFE_ATTRIBUTES = ['id', 'firstName', 'lastName', 'email', 'phone', 'role', 'status', 'companyId', 'branchId', 'lastLogin', 'createdAt'];

// List transporters (for dispatch assignment)
router.get('/transporters', authenticate, authorize('SUPER_ADMIN', 'COMPANY_ADMIN', 'DISPATCH_AGENT'), async (req, res) => {
  try {
    const where = { status: 'ACTIVE', role: 'TRANSPORTER' };

    if (req.user.role === 'COMPANY_ADMIN' || req.user.role === 'DISPATCH_AGENT') {
      where.companyId = req.user.companyId;
    } else if (req.query.companyId) {
      where.companyId = req.query.companyId;
    }

    const users = await User.findAll({
      where,
      attributes: ['id', 'firstName', 'lastName', 'email', 'phone', 'role'],
    });

    res.json({ message: 'Transporters retrieved', data: users });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// List users
router.get('/', authenticate, authorize('SUPER_ADMIN', 'COMPANY_ADMIN'), async (req, res) => {
  try {
    const limit = parseInt(req.query.limit) || 20;
    const offset = parseInt(req.query.offset) || 0;

    const where = {};

    // Company admins can only see their own company's users
    if (req.user.role === 'COMPANY_ADMIN') {
      where.companyId = req.user.companyId;
    } else if (req.query.companyId) {
      where.companyId = req.query.companyId;
    }

    if (req.query.role) where.role = req.query.role;
    if (req.query.status) where.status = req.query.status;
    if (req.query.search) {
      where[Op.or] = [
        { firstName: { [Op.like]: `%${req.query.search}%` } },
        { lastName:  { [Op.like]: `%${req.query.search}%` } },
        { email:     { [Op.like]: `%${req.query.search}%` } },
      ];
    }

    const { count, rows } = await User.findAndCountAll({
      where,
      attributes: SAFE_ATTRIBUTES,
      limit,
      offset,
      order: [['createdAt', 'DESC']],
    });

    res.json({ message: 'Users retrieved', data: { total: count, users: rows, limit, offset } });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Get single user
router.get('/:id', authenticate, authorize('SUPER_ADMIN', 'COMPANY_ADMIN'), async (req, res) => {
  try {
    const user = await User.findByPk(req.params.id, { attributes: SAFE_ATTRIBUTES });
    if (!user) return res.status(404).json({ error: 'User not found' });
    res.json({ data: user });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// Create user
const createSchema = authSchemas.register;
router.post('/', authenticate, authorize('SUPER_ADMIN', 'COMPANY_ADMIN'), validate(createSchema), async (req, res) => {
  try {
    let resolvedCompanyId = null;
    let resolvedBranchId = req.body.branchId || null;

    if (req.user.role === 'COMPANY_ADMIN') {
      // COMPANY_ADMIN: always use their own companyId — never trust frontend value.
      resolvedCompanyId = req.user.companyId;
      if (['SUPER_ADMIN'].includes(req.body.role)) {
        return res.status(403).json({ error: 'Insufficient permissions to assign this role' });
      }
    } else if (req.user.role === 'SUPER_ADMIN') {
      // SUPER_ADMIN: validate that the supplied companyId actually exists.
      if (req.body.companyId) {
        const company = await Company.findByPk(req.body.companyId, { attributes: ['id'] });
        if (!company) {
          return res.status(422).json({ error: 'Invalid companyId: company does not exist' });
        }
        resolvedCompanyId = company.id;
      }
    }

    // Validate branchId belongs to the resolved company when both are provided.
    if (resolvedBranchId && resolvedCompanyId) {
      const { Branch } = require('../models');
      const branch = await Branch.findByPk(resolvedBranchId, { attributes: ['id', 'companyId'] });
      if (!branch || branch.companyId !== resolvedCompanyId) {
        return res.status(422).json({ error: 'Invalid branchId: branch does not belong to the specified company' });
      }
    }

    const existing = await User.findOne({ where: { email: req.body.email } });
    if (existing) return res.status(409).json({ error: 'Email already in use' });

    const user = await User.create({
      firstName: req.body.firstName,
      lastName: req.body.lastName,
      email: req.body.email,
      phone: req.body.phone || null,
      password: req.body.password,
      role: req.body.role || 'INDEPENDENT_USER',
      companyId: resolvedCompanyId,
      branchId: resolvedBranchId,
    });

    const safe = SAFE_ATTRIBUTES.reduce((obj, k) => ({ ...obj, [k]: user[k] }), {});
    res.status(201).json({ message: 'User created', data: safe });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

// Update user status / role
const updateSchema = Joi.object({
  firstName: Joi.string().min(1).max(100).optional(),
  lastName: Joi.string().min(1).max(100).optional(),
  email: Joi.string().email().optional(),
  phone: Joi.string().optional().allow('', null),
  status: Joi.string().valid('ACTIVE', 'INACTIVE', 'SUSPENDED').optional(),
  role: Joi.string().valid('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','RECOVERY_OFFICER','COMPANY_AGENT','INDEPENDENT_USER','TRANSPORTER').optional(),
  companyId: Joi.string().uuid().optional().allow(null),
  branchId: Joi.string().uuid().optional().allow(null),
  password: Joi.string().min(8).optional(),
});

router.put('/:id', authenticate, authorize('SUPER_ADMIN', 'COMPANY_ADMIN'), validate(updateSchema), async (req, res) => {
  try {
    const user = await User.findByPk(req.params.id);
    if (!user) return res.status(404).json({ error: 'User not found' });

    // COMPANY_ADMIN can only edit users within their own company.
    if (req.user.role === 'COMPANY_ADMIN') {
      if (user.companyId !== req.user.companyId) {
        return res.status(403).json({ error: 'Access denied' });
      }
      // COMPANY_ADMIN cannot change companyId or elevate to SUPER_ADMIN.
      delete req.body.companyId;
      if (req.body.role === 'SUPER_ADMIN') {
        return res.status(403).json({ error: 'Insufficient permissions to assign this role' });
      }
    }

    // SUPER_ADMIN: validate companyId exists if being changed.
    if (req.user.role === 'SUPER_ADMIN' && req.body.companyId) {
      const company = await Company.findByPk(req.body.companyId, { attributes: ['id'] });
      if (!company) {
        return res.status(422).json({ error: 'Invalid companyId: company does not exist' });
      }
    }

    // Check email uniqueness if changing.
    if (req.body.email && req.body.email !== user.email) {
      const exists = await User.findOne({ where: { email: req.body.email } });
      if (exists) return res.status(409).json({ error: 'Email already in use' });
    }

    await user.update(req.body);
    const safe = SAFE_ATTRIBUTES.reduce((obj, k) => ({ ...obj, [k]: user[k] }), {});
    res.json({ message: 'User updated', data: safe });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

// Delete user (SUPER_ADMIN only — soft delete)
router.delete('/:id', authenticate, authorize('SUPER_ADMIN'), async (req, res) => {
  try {
    const user = await User.findByPk(req.params.id);
    if (!user) return res.status(404).json({ error: 'User not found' });
    if (user.role === 'SUPER_ADMIN') return res.status(403).json({ error: 'Cannot delete a SUPER_ADMIN account' });
    await user.update({ status: 'INACTIVE' });
    res.json({ message: 'User deactivated' });
  } catch (err) {
    res.status(400).json({ error: err.message });
  }
});

module.exports = router;
