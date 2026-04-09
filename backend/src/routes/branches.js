const express = require('express');
const router = express.Router();
const BranchController = require('../controllers/BranchController');
const { authenticate, authorize } = require('../middleware/auth');

// All routes require authentication
router.use(authenticate);

// Create branch
router.post(
  '/:companyId',
  authorize('SUPER_ADMIN', 'COMPANY_ADMIN'),
  BranchController.createBranch
);

// List branches by company
router.get(
  '/:companyId',
  authorize('SUPER_ADMIN', 'COMPANY_ADMIN', 'COMPANY_AGENT'),
  BranchController.listBranches
);

// Get specific branch
router.get(
  '/:companyId/:id',
  authorize('SUPER_ADMIN', 'COMPANY_ADMIN', 'COMPANY_AGENT'),
  BranchController.getBranch
);

// Update branch
router.put(
  '/:companyId/:id',
  authorize('SUPER_ADMIN', 'COMPANY_ADMIN'),
  BranchController.updateBranch
);

// Delete branch
router.delete(
  '/:companyId/:id',
  authorize('SUPER_ADMIN', 'COMPANY_ADMIN'),
  BranchController.deleteBranch
);

// Update branch status
router.patch(
  '/:companyId/:id/status',
  authorize('SUPER_ADMIN', 'COMPANY_ADMIN'),
  BranchController.updateBranchStatus
);

module.exports = router;
