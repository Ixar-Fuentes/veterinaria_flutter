const express = require("express");
const router = express.Router();

const {
    obtenerPerros,
    crearPerro
} = require("../controllers/perroController");

router.get("/", obtenerPerros);
router.post("/", crearPerro);

module.exports = router;