const express = require('express');
const router = express.Router();
const PaymentController = require('../controllers/PaymentController');
const { authenticate, authorize } = require('../middleware/auth');
const { validateApiKey, checkScope } = require('../middleware/apiKey');
const { validate, paymentSchemas } = require('../middleware/validate');

// API Key routes
router.post('/api-create', validateApiKey, checkScope('payments:write'), validate(paymentSchemas.create), PaymentController.createPayment);
router.get('/api-list', validateApiKey, checkScope('payments:read'), PaymentController.listPayments);

// JWT routes
router.use(authenticate);

router.post('/', authorize('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','INDEPENDENT_USER'), validate(paymentSchemas.create), PaymentController.createPayment);
router.get('/', authorize('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','RECOVERY_OFFICER','INDEPENDENT_USER'), PaymentController.listPayments);
router.get('/company/:companyId/stats', authorize('SUPER_ADMIN','COMPANY_ADMIN'), PaymentController.getPaymentStats);
router.get('/shipment/:shipmentId', authorize('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','RECOVERY_OFFICER','INDEPENDENT_USER'), PaymentController.getShipmentPayment);
router.get('/:id', authorize('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','RECOVERY_OFFICER','INDEPENDENT_USER'), PaymentController.getPayment);
router.post('/:id/complete', authorize('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','INDEPENDENT_USER'), validate(paymentSchemas.complete), PaymentController.completePayment);
router.post('/:id/fail', authorize('SUPER_ADMIN','COMPANY_ADMIN','RECOVERY_OFFICER'), PaymentController.failPayment);
router.post('/:id/refund', authorize('SUPER_ADMIN','COMPANY_ADMIN'), PaymentController.refundPayment);

module.exports = router;
