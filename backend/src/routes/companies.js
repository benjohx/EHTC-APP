const express = require('express');
const router = express.Router();
const CompanyController = require('../controllers/CompanyController');
const { authenticate, authorize, belongsToCompany } = require('../middleware/auth');
const { validate, companySchemas } = require('../middleware/validate');

router.use(authenticate);

router.post('/', authorize('SUPER_ADMIN'), validate(companySchemas.create), CompanyController.createCompany);
router.get('/active', authorize('SUPER_ADMIN','COMPANY_ADMIN','DISPATCH_AGENT','RECOVERY_OFFICER','COMPANY_AGENT','INDEPENDENT_USER','TRANSPORTER'), CompanyController.listActiveCompanies);
router.get('/', authorize('SUPER_ADMIN'), CompanyController.listCompanies);
router.get('/:id', authorize('SUPER_ADMIN','COMPANY_ADMIN'), belongsToCompany, CompanyController.getCompany);
router.put('/:id', authorize('SUPER_ADMIN','COMPANY_ADMIN'), belongsToCompany, validate(companySchemas.update), CompanyController.updateCompany);
router.patch('/:id/status', authorize('SUPER_ADMIN'), CompanyController.setCompanyStatus);
router.delete('/:id', authorize('SUPER_ADMIN'), CompanyController.deleteCompany);
router.post('/:id/api-integration/toggle', authorize('SUPER_ADMIN','COMPANY_ADMIN'), belongsToCompany, CompanyController.toggleApiIntegration);
router.post('/:id/webhooks/toggle', authorize('SUPER_ADMIN','COMPANY_ADMIN'), belongsToCompany, CompanyController.toggleWebhooks);
router.post('/:id/api-keys/generate', authorize('SUPER_ADMIN','COMPANY_ADMIN'), belongsToCompany, CompanyController.generateApiKey);
router.get('/:id/api-keys', authorize('SUPER_ADMIN','COMPANY_ADMIN'), belongsToCompany, CompanyController.listApiKeys);
router.delete('/:id/api-keys/:keyId', authorize('SUPER_ADMIN','COMPANY_ADMIN'), belongsToCompany, CompanyController.revokeApiKey);

module.exports = router;
