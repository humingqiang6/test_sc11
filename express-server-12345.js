const express = require('express');
const app = express();
const port = 3000;

// Simple middleware to parse JSON
app.use(express.json());

// A simple route
app.get('/', (req, res) => {
  res.send('Hello World! Express server is running on port 3000');
});

// Another route for testing
app.get('/test', (req, res) => {
  res.json({ message: 'This is a test route', timestamp: new Date() });
});

// Start the server
app.listen(port, () => {
  console.log(`Express server is listening at http://localhost:${port}`);
});