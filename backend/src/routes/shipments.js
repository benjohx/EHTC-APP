const express = require('express');
const router = express.Router();
const ShipmentController = require('../controllers/ShipmentController');
const { authenticate, authorize } = require('../middleware/auth');
const { validateApiKey, checkScope } = require('../middleware/apiKey');
const { validate, shipmentSchemas } = require('../middleware/validate');
const { publicTrackingLimiter } = require('../middleware/rateLimiter');

// Public
router.get('/track/:trackingNumber', publicTrackingLimiter, ShipmentController.publicTracking);

// API Key routes
router.post('/api-create', validateApiKey, checkScope('shipments:write'), validate(shipmentSchemas.create), ShipmentController.createShipment);
router.get('/api-list', validateApiKey, checkScope('shipments:read'), ShipmentController.listShipments);
router.get('/api/:id', validateApiKey, checkScope('shipments:read'), ShipmentController.getShipment);

// JWT routes
router.post('/',
  authenticate,
  authorize('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','COMPANY_AGENT','INDEPENDENT_USER'),
  validate(shipmentSchemas.create),
  ShipmentController.createShipment
);
router.put('/:id',
  authenticate,
  authorize('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','COMPANY_AGENT','INDEPENDENT_USER'),
  ShipmentController.updateShipment
);
router.post('/:id/confirm',
  authenticate,
  authorize('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT'),
  ShipmentController.confirmShipment
);
router.post('/:id/dispatch',
  authenticate,
  authorize('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT'),
  validate(shipmentSchemas.dispatch),
  ShipmentController.dispatchShipment
);
router.post('/:id/tracking',
  authenticate,
  authorize('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT'),
  validate(shipmentSchemas.tracking),
  ShipmentController.updateTracking
);
router.post('/:id/deliver',
  authenticate,
  authorize('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','RECOVERY_OFFICER','COMPANY_AGENT'),
  validate(shipmentSchemas.deliver),
  ShipmentController.deliverShipment
);
router.get('/', authenticate, ShipmentController.listShipments);
router.get('/:id', authenticate, ShipmentController.getShipment);
router.get('/:id/tracking', authenticate, ShipmentController.getTrackingHistory);

// Payment status update for RECOVERY_OFFICER
router.patch('/:id/payment-status',
  authenticate,
  authorize('SUPER_ADMIN','COMPANY_ADMIN','RECOVERY_OFFICER'),
  ShipmentController.updatePaymentStatus
);

module.exports = router;
