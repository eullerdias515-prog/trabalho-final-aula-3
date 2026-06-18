const express = require('express');
const app = express();

const servicosRoutes = require('./routes/servicos.routes');

app.use(express.json());

app.use('/', servicosRoutes);

module.exports = app;