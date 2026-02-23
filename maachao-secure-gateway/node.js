const express = require('express');
const app = express();

app.get('/api/status', (req, res) => {
  res.json({
    status: 'secure',
    message: 'Maachao Gateway Active'
  });
});

app.listen(3000, '127.0.0.1', () => {
  console.log('Backend running on 127.0.0.1:3000');
});