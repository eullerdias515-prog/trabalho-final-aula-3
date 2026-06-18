const express = require('express');
const router = express.Router();

const { listar } = require('../controllers/servicosController');

router.get('/servicos', listar);

module.exports = router;