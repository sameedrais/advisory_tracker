const axios = require('axios');

const token = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOjEsImlhdCI6MTc3NTAyODk4MSwiZXhwIjoxNzc1MTE1MzgxfQ.KWTfAZ4QDsTY1qB2u2hhod7n7B4vywH_ER-dC_ru06w';
const url = 'http://localhost:3000/api/admin/sheets/93/push';

async function test() {
  try {
    const response = await axios.post(url, { teamId: 46 }, {
      headers: {
        'Authorization': `Bearer ${token}`,
        'Content-Type': 'application/json'
      }
    });
    console.log('Success:', response.status, response.data);
  } catch (error) {
    console.error('Error:', error.response?.status, error.response?.data || error.message);
  }
}

test();
