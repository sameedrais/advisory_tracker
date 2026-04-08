const jwt = require('jsonwebtoken');
const path = require('path');
require('dotenv').config({ path: path.join(__dirname, '.env') });

const secret = process.env.JWT_SECRET;
const payload = { userId: 1 };
const token = jwt.sign(payload, secret, { expiresIn: '24h' });

console.log(token);
