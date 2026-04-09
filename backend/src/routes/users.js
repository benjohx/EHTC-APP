const express = require('express');
const router = express.Router();
const { Op } = require('sequelize');
const User = require('../models/User');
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
    // Company admin can only create users for their own company
    if (req.user.role === 'COMPANY_ADMIN') {
      req.body.companyId = req.user.companyId;
      // Company admin cannot create SUPER_ADMIN
      if (['SUPER_ADMIN'].includes(req.body.role)) {
        return res.status(403).json({ error: 'Insufficient permissions to assign this role' });
      }
    }

    const existing = await User.findOne({ where: { email: req.body.email } });
    if (existing) return res.status(409).json({ error: 'Email already in use' });

    const user = await User.create(req.body);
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

    // Company admin scope check
    if (req.user.role === 'COMPANY_ADMIN' && user.companyId !== req.user.companyId) {
      return res.status(403).json({ error: 'Access denied' });
    }

    // Check email uniqueness if changing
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
