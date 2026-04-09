const { User, Company } = require('../models');
const { generateTokens } = require('../utils/jwt');

class AuthService {
  static async register(userData) {
    try {
      // Check if user already exists
      const existingUser = await User.findOne({
        where: { email: userData.email }
      });

      if (existingUser) {
        throw new Error('Email already registered');
      }

      // Create user
      const user = await User.create({
        firstName: userData.firstName,
        lastName: userData.lastName,
        email: userData.email,
        phone: userData.phone,
        password: userData.password,
        role: userData.role || 'INDEPENDENT_USER',
        companyId: userData.companyId,
        branchId: userData.branchId,
      });

      // Generate tokens
      const tokens = generateTokens(
        user.id,
        user.email,
        user.role,
        user.companyId
      );

      return {
        user: {
          id: user.id,
          firstName: user.firstName,
          lastName: user.lastName,
          email: user.email,
          phone: user.phone,
          role: user.role,
        },
        ...tokens,
      };
    } catch (error) {
      throw error;
    }
  }

  static async login(email, password) {
    try {
      const user = await User.findOne({
        where: { email },
        include: {
          model: Company,
          as: 'company',
          attributes: ['id', 'name', 'status'],
        }
      });

      if (!user) {
        throw new Error('Invalid credentials');
      }

      const isPasswordValid = await user.comparePassword(password);
      if (!isPasswordValid) {
        throw new Error('Invalid credentials');
      }

      if (user.status !== 'ACTIVE') {
        throw new Error('User account is inactive');
      }

      // Update last login
      await user.update({ lastLogin: new Date() });

      // Generate tokens
      const tokens = generateTokens(
        user.id,
        user.email,
        user.role,
        user.companyId
      );

      return {
        user: {
          id: user.id,
          firstName: user.firstName,
          lastName: user.lastName,
          email: user.email,
          phone: user.phone,
          role: user.role,
          companyId: user.companyId,
          company: user.company,
        },
        ...tokens,
      };
    } catch (error) {
      throw error;
    }
  }

  static async refreshToken(refreshToken) {
    try {
      const { verifyRefreshToken } = require('../utils/jwt');
      const decoded = verifyRefreshToken(refreshToken);

      if (!decoded) {
        throw new Error('Invalid refresh token');
      }

      const user = await User.findByPk(decoded.userId);
      if (!user || user.status !== 'ACTIVE') {
        throw new Error('User not found or inactive');
      }

      const tokens = generateTokens(
        user.id,
        user.email,
        user.role,
        user.companyId
      );

      return tokens;
    } catch (error) {
      throw error;
    }
  }

  static async getUserById(userId) {
    try {
      const user = await User.findByPk(userId, {
        attributes: {
          exclude: ['password']
        },
        include: [
          {
            model: Company,
            as: 'company',
            attributes: ['id', 'name', 'status']
          }
        ]
      });

      return user;
    } catch (error) {
      throw error;
    }
  }
}

module.exports = AuthService;
