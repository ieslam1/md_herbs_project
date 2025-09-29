const express = require('express');
const corsMiddleware = require('../middleware/cors');
const {
  register,
  login,
  refreshToken,
  verifyEmail,
  resendVerificationEmail,
  forgotPassword,
  resetPassword
} = require('../controllers/authController');
const {
  userRegistration,
  userLogin,
  doctorRegistration,
  handleValidationErrors
} = require('../middleware/validation');
const {
  authLimiter,
  passwordResetLimiter,
  emailVerificationLimiter
} = require('../middleware/security');

const router = express.Router();

// Public auth routes with rate limiting
router.post('/register',
  corsMiddleware,
  authLimiter,
  userRegistration,
  handleValidationErrors,
  register
);

router.post('/register/doctor',
  authLimiter,
  doctorRegistration,
  handleValidationErrors,
  register
);

router.post('/login',
  authLimiter,
  userLogin,
  handleValidationErrors,
  login
);

router.post('/refresh-token',
  refreshToken
);

router.get('/verify-email/:token',
  verifyEmail
);

router.post('/resend-verification',
  emailVerificationLimiter,
  resendVerificationEmail
);

router.post('/forgot-password',
  passwordResetLimiter,
  forgotPassword
);

router.post('/reset-password/:token',
  passwordResetLimiter,
  resetPassword
);

module.exports = router;