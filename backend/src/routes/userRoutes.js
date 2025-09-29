const express = require('express');
const {
  getProfile,
  updateProfile,
  uploadProfileImage,
  changePassword,
  getDoctors,
  getDoctorById,
  deactivateAccount,
  getAllUsers,
  updateDoctorStatus
} = require('../controllers/userController');
const {
  authenticate,
  authorize,
  optionalAuth
} = require('../middleware/auth');
const {
  mongoId,
  handleValidationErrors
} = require('../middleware/validation');
const { uploadLimiter } = require('../middleware/security');

const router = express.Router();

// Public routes
router.get('/doctors', getDoctors);
router.get('/doctors/:id', mongoId, handleValidationErrors, getDoctorById);

// Protected routes (require authentication)
router.use(authenticate);

// User profile routes
router.get('/profile', getProfile);
router.put('/profile', updateProfile);
router.post('/profile/image', uploadLimiter, uploadProfileImage);
router.put('/change-password', changePassword);
router.delete('/deactivate', deactivateAccount);

// Admin routes
router.get('/', authorize('admin', 'content_manager'), getAllUsers);
router.put('/doctors/:id/status',
  authorize('admin', 'content_manager'),
  mongoId,
  handleValidationErrors,
  updateDoctorStatus
);

module.exports = router;