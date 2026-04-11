const Joi = require('joi');

const validate = (schema, target = 'body') => (req, res, next) => {
  const { error, value } = schema.validate(req[target], { abortEarly: false, stripUnknown: true });
  if (error) {
    const details = error.details.map(d => d.message.replace(/"/g, "'"));
    console.error('[Validation] Failed on', req.path, '-', details.join(' | '));
    return res.status(422).json({ error: 'Validation failed', details });
  }
  req[target] = value;
  next();
};

// ── Auth schemas ──────────────────────────────────────────────────
const authSchemas = {
  login: Joi.object({
    email: Joi.string().email().required(),
    password: Joi.string().min(6).required(),
  }),
  register: Joi.object({
    firstName: Joi.string().min(1).max(100).required(),
    lastName: Joi.string().min(1).max(100).required(),
    email: Joi.string().email().required(),
    phone: Joi.string().pattern(/^\+?[0-9\s\-()]{7,20}$/).optional().allow('', null),
    password: Joi.string().min(8).pattern(/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)/).required()
      .messages({ 'string.pattern.base': 'Password must contain uppercase, lowercase, and a number' }),
    role: Joi.string().valid('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','RECOVERY_OFFICER','COMPANY_AGENT','INDEPENDENT_USER','TRANSPORTER').optional(),
    companyId: Joi.string().uuid().empty('').optional().allow(null),
    branchId: Joi.string().uuid().empty('').optional().allow(null),
  }),
};

// ── Shipment schemas ──────────────────────────────────────────────
const shipmentSchemas = {
  create: Joi.object({
    senderType: Joi.string().valid('BRANCH', 'INDEPENDENT_USER').optional(),
    senderName: Joi.string().min(1).max(200).optional(),
    senderEmail: Joi.string().email().optional().allow('', null),
    senderPhone: Joi.string().optional().allow('', null),
    senderAddress: Joi.string().optional().allow('', null),
    receiverName: Joi.string().min(1).max(200).required(),
    receiverEmail: Joi.string().email().optional().allow('', null),
    receiverPhone: Joi.string().required(),
    receiverAddress: Joi.string().required(),
    receiverCity: Joi.string().optional().allow('', null),
    priority: Joi.string().valid('LOW','NORMAL','HIGH','URGENT').default('NORMAL'),
    totalWeight: Joi.number().positive().optional().allow(null),
    weightUnit: Joi.string().valid('KG','LB','G').default('KG'),
    totalAmount: Joi.number().min(0).required(),
    currency: Joi.string().default('RWF'),
    companyId: Joi.string().uuid().optional().allow(null),
    departmentBranchId: Joi.string().uuid().optional().allow(null),
    insuranceAmount: Joi.number().min(0).optional().allow(null),
    references: Joi.string().optional().allow('', null),
    estimatedDeliveryTime: Joi.date().iso().optional().allow(null),
    items: Joi.array().items(
      Joi.object({
        commodity: Joi.string().required(),
        description: Joi.string().optional().allow('', null),
        quantity: Joi.number().integer().min(1).required(),
        unit: Joi.string().default('PIECE'),
        unitPrice: Joi.number().min(0).required(),
        totalPrice: Joi.number().min(0).required(),
        weight: Joi.number().positive().optional().allow(null),
        weightUnit: Joi.string().valid('KG','LB','G').default('KG'),
        currency: Joi.string().default('RWF'),
      })
    ).min(1).required(),
  }),
  dispatch: Joi.object({
    transporterId: Joi.string().uuid().optional().allow(null),
    vehicleId: Joi.string().uuid().optional().allow(null),
    departureTime: Joi.date().iso().optional(),
    notes: Joi.string().optional().allow('', null),
  }),
  tracking: Joi.object({
    status: Joi.string().valid('IN_TRANSIT','RETURNED','CANCELLED').optional().allow('', null),
    location: Joi.string().optional().allow('', null),
    latitude: Joi.number().min(-90).max(90).optional().allow(null),
    longitude: Joi.number().min(-180).max(180).optional().allow(null),
    description: Joi.string().optional().allow('', null),
  }),
  deliver: Joi.object({
    deliveryType: Joi.string().valid('FULL','PARTIAL','REJECT').required(),
    deliveryNotes: Joi.string().when('deliveryType', {
      is: Joi.valid('PARTIAL','REJECT'),
      then: Joi.required(),
      otherwise: Joi.optional().allow('', null),
    }),
    proofOfDelivery: Joi.object().optional().allow(null),
  }),
};

// ── Company schemas ───────────────────────────────────────────────
const companySchemas = {
  create: Joi.object({
    name: Joi.string().min(1).max(200).required(),
    registrationNumber: Joi.string().optional().allow('', null),
    email: Joi.string().email().optional().allow(null).empty('').default(null),
    phone: Joi.string().optional().allow('', null),
    country: Joi.string().default('RW'),
    city: Joi.string().optional().allow('', null),
    address: Joi.string().optional().allow('', null),
    taxId: Joi.string().optional().allow('', null),
    currency: Joi.string().default('RWF'),
    // Optional company admin user
    adminFirstName: Joi.string().min(1).max(100).optional().allow('', null),
    adminLastName: Joi.string().min(1).max(100).optional().allow('', null),
    adminEmail: Joi.string().email().optional().allow(null).empty('').default(null),
    adminPhone: Joi.string().optional().allow('', null),
    adminPassword: Joi.string().min(8).optional().allow('', null),
  }),
  update: Joi.object({
    name: Joi.string().min(1).max(200).optional(),
    email: Joi.string().email().optional().allow(null).empty('').default(null),
    phone: Joi.string().optional().allow('', null),
    city: Joi.string().optional().allow('', null),
    address: Joi.string().optional().allow('', null),
  }),
};

// ── Branch schemas ────────────────────────────────────────────────
const branchSchemas = {
  create: Joi.object({
    name: Joi.string().min(1).max(200).required(),
    code: Joi.string().min(1).max(20).required(),
    email: Joi.string().email().optional().allow(null).empty('').default(null),
    phone: Joi.string().optional().allow('', null),
    address: Joi.string().optional().allow('', null),
    city: Joi.string().optional().allow('', null),
    country: Joi.string().default('RW'),
    latitude: Joi.number().min(-90).max(90).optional().allow(null),
    longitude: Joi.number().min(-180).max(180).optional().allow(null),
    manager: Joi.string().optional().allow('', null),
  }),
};

// ── Payment schemas ───────────────────────────────────────────────
const paymentSchemas = {
  create: Joi.object({
    shipmentId: Joi.string().uuid().required(),
    amount: Joi.number().min(0).required(),
    currency: Joi.string().default('RWF'),
    paymentMethod: Joi.string().valid('CASH','BANK_TRANSFER','MOBILE_MONEY','CARD','OTHER').required(),
    transactionReference: Joi.string().optional().allow('', null),
    dueDate: Joi.date().iso().optional().allow(null),
    notes: Joi.string().optional().allow('', null),
  }),
  complete: Joi.object({
    transactionReference: Joi.string().optional().allow('', null),
    notes: Joi.string().optional().allow('', null),
  }),
};

module.exports = {
  validate,
  authSchemas,
  shipmentSchemas,
  companySchemas,
  branchSchemas,
  paymentSchemas,
};
