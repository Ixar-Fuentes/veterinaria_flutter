const express = require("express");
const router = express.Router();

const {
    obtenerPropietarios,
    crearPropietario
} = require("../controllers/propietarioController");

router.get("/", obtenerPropietarios);
router.post("/", crearPropietario);

module.exports = router;