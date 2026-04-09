const express = require('express');
const router = express.Router();
const sequelize = require('../config/database');

router.get('/', async (_req, res) => {
  try {
    const [towns] = await sequelize.query(
      'SELECT id, name, state FROM Towns ORDER BY name, state'
    );
    res.json({ data: towns });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;
