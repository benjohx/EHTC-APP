const AuthService = require('../services/AuthService');

class AuthController {
  static async register(req, res) {
    try {
      const result = await AuthService.register({
        firstName: req.body.firstName,
        lastName: req.body.lastName,
        email: req.body.email,
        phone: req.body.phone,
        password: req.body.password,
        role: req.body.role,
        companyId: req.body.companyId,
        branchId: req.body.branchId,
      });

      res.status(201).json({
        message: 'User registered successfully',
        data: result,
      });
    } catch (error) {
      res.status(400).json({ error: error.message });
    }
  }

  static async login(req, res) {
    try {
      const { email, password } = req.body;

      if (!email || !password) {
        return res.status(400).json({ error: 'Email and password required' });
      }

      const result = await AuthService.login(email, password);

      res.json({
        message: 'Login successful',
        data: result,
      });
    } catch (error) {
      res.status(401).json({ error: error.message });
    }
  }

  static async refreshToken(req, res) {
    try {
      const { refreshToken } = req.body;

      if (!refreshToken) {
        return res.status(400).json({ error: 'Refresh token required' });
      }

      const tokens = await AuthService.refreshToken(refreshToken);

      res.json({
        message: 'Token refreshed',
        data: tokens,
      });
    } catch (error) {
      res.status(401).json({ error: error.message });
    }
  }

  static async getProfile(req, res) {
    try {
      const user = await AuthService.getUserById(req.user.id);

      res.json({
        message: 'User profile retrieved',
        data: user,
      });
    } catch (error) {
      res.status(500).json({ error: error.message });
    }
  }

  static async logout(req, res) {
    // In a real application, you might blacklist the token
    res.json({ message: 'Logged out successfully' });
  }
}

module.exports = AuthController;
