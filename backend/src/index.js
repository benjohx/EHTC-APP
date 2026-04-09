require('dotenv').config();

// Fail fast if required env vars are missing
const REQUIRED_ENV_VARS = [
  'DB_HOST', 'DB_USER', 'DB_PASSWORD', 'DB_NAME',
  'JWT_SECRET', 'REFRESH_TOKEN_SECRET', 'WEBHOOK_SECRET',
];
const missingVars = REQUIRED_ENV_VARS.filter(v => process.env[v] === undefined);
if (missingVars.length > 0) {
  console.error(`Missing required environment variables: ${missingVars.join(', ')}`);
  process.exit(1);
}

const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const bodyParser = require('body-parser');

const logger = require('./utils/logger');
const sequelize = require('./config/database');
require('./models'); // load associations

const { apiLimiter } = require('./middleware/rateLimiter');

// Routes
const authRoutes = require('./routes/auth');
const shipmentRoutes = require('./routes/shipments');
const companyRoutes = require('./routes/companies');
const branchRoutes = require('./routes/branches');
const paymentRoutes = require('./routes/payments');
const webhookRoutes = require('./routes/webhooks');
const townRoutes = require('./routes/towns');
const userRoutes = require('./routes/users');

const app = express();
const PORT = process.env.PORT || 5000;
const isProd = process.env.NODE_ENV === 'production';

// ── Security headers ──────────────────────────────────────────────
app.use(helmet());

// ── CORS ──────────────────────────────────────────────────────────
const allowedOrigins = (process.env.ALLOWED_ORIGINS || 'http://localhost:3000').split(',');
app.use(cors({
  origin: (origin, cb) => {
    if (!origin || allowedOrigins.includes(origin)) return cb(null, true);
    cb(new Error('Not allowed by CORS'));
  },
  credentials: true,
}));

// ── Body parsing ──────────────────────────────────────────────────
app.use(bodyParser.json({ limit: '2mb' }));
app.use(bodyParser.urlencoded({ extended: true, limit: '2mb' }));

// ── Request logging ───────────────────────────────────────────────
app.use((req, _res, next) => {
  logger.info(`${req.method} ${req.path}`, {
    ip: req.ip,
    userAgent: req.get('user-agent'),
  });
  next();
});

// ── Global rate limit ─────────────────────────────────────────────
app.use('/api/', apiLimiter);

// ── Health check ──────────────────────────────────────────────────
app.get('/health', async (_req, res) => {
  try {
    await sequelize.authenticate();
    res.json({ status: 'OK', db: 'connected', timestamp: new Date().toISOString() });
  } catch {
    res.status(503).json({ status: 'ERROR', db: 'disconnected' });
  }
});

// ── API Routes ────────────────────────────────────────────────────
app.use('/api/v1/auth', authRoutes);
app.use('/api/v1/shipments', shipmentRoutes);
app.use('/api/v1/companies', companyRoutes);
app.use('/api/v1/branches', branchRoutes);
app.use('/api/v1/payments', paymentRoutes);
app.use('/api/v1/webhooks', webhookRoutes);
app.use('/api/v1/towns', townRoutes);
app.use('/api/v1/users', userRoutes);

// ── 404 ───────────────────────────────────────────────────────────
app.use((_req, res) => res.status(404).json({ error: 'Route not found' }));

// ── Global error handler ──────────────────────────────────────────
app.use((err, req, res, _next) => {
  logger.error(err.message, { stack: err.stack, path: req.path, method: req.method });
  res.status(err.status || 500).json({
    error: isProd ? 'Internal server error' : err.message,
  });
});

// ── Bootstrap ─────────────────────────────────────────────────────
const startServer = async () => {
  try {
    await sequelize.authenticate();
    logger.info('Database connected');

    // In development, sync carefully. In production, use migrations.
    if (!isProd) {
      await sequelize.sync();
      logger.info('Database synced (development mode)');
    } else {
      // Production: only validate connection, never auto-alter schema
      logger.info('Production mode: skipping auto-sync. Use migrations.');
    }

    app.listen(PORT, () => {
      logger.info(`Server running on port ${PORT} [${process.env.NODE_ENV}]`);
      console.log(`
═══════════════════════════════════════
  Logistics Platform API Server
═══════════════════════════════════════
  Environment: ${process.env.NODE_ENV}
  Port: ${PORT}
  API Base: http://localhost:${PORT}/api/v1
═══════════════════════════════════════`);
    });
  } catch (error) {
    logger.error('Failed to start server', { error: error.message });
    process.exit(1);
  }
};

startServer();
module.exports = app;
