const crypto = require('crypto');
const { ApiKey, Company } = require('../models');

const validateApiKey = async (req, res, next) => {
  try {
    const apiKey = req.headers['x-api-key'];
    
    if (!apiKey) {
      return res.status(401).json({ error: 'API Key required' });
    }

    // Hash the incoming API key
    const keyHash = crypto.createHash('sha256').update(apiKey).digest('hex');

    // Find the API key in database
    const keyRecord = await ApiKey.findOne({
      where: { keyHash },
      include: { association: 'company', attributes: ['id', 'name', 'status'] }
    });

    if (!keyRecord) {
      return res.status(401).json({ error: 'Invalid API Key' });
    }

    // Check if key is active
    if (keyRecord.status !== 'ACTIVE') {
      return res.status(401).json({ error: 'API Key is not active' });
    }

    // Check if key is expired
    if (keyRecord.expiresAt && new Date(keyRecord.expiresAt) < new Date()) {
      return res.status(401).json({ error: 'API Key has expired' });
    }

    // Check IP whitelist if configured
    if (keyRecord.allowedIps && keyRecord.allowedIps.length > 0) {
      const clientIp = req.ip || req.connection.remoteAddress;
      if (!keyRecord.allowedIps.includes(clientIp)) {
        return res.status(403).json({ error: 'IP not whitelisted for this API Key' });
      }
    }

    // Update last used timestamp
    await keyRecord.update({ lastUsedAt: new Date() });

    // Attach company info and scopes to request
    req.apiKey = {
      id: keyRecord.id,
      companyId: keyRecord.companyId,
      scopes: keyRecord.scopes,
    };

    // Populate req.user so shared controller/service logic doesn't crash.
    // API key requests are scoped to their company; there is no individual user.
    req.user = {
      id: null,
      email: null,
      role: 'API_KEY',
      companyId: keyRecord.companyId,
      branchId: null,
    };

    next();
  } catch (error) {
    console.error('API Key validation error:', error);
    res.status(500).json({ error: 'API Key validation failed' });
  }
};

const checkScope = (...requiredScopes) => {
  return (req, res, next) => {
    if (!req.apiKey) {
      return res.status(401).json({ error: 'API Key required' });
    }

    const hasScope = requiredScopes.some(scope => 
      req.apiKey.scopes.includes(scope) || req.apiKey.scopes.includes('*')
    );

    if (!hasScope) {
      return res.status(403).json({ 
        error: 'Insufficient API Key permissions',
        required: requiredScopes,
        available: req.apiKey.scopes
      });
    }

    next();
  };
};

module.exports = {
  validateApiKey,
  checkScope,
};
