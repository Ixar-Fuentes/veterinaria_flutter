const express = require("express");
const router = express.Router();

const {
    obtenerHistorialPorPerro,
    crearHistorial
} = require("../controllers/historialController");

router.get("/:id", obtenerHistorialPorPerro);

router.post("/", crearHistorial);

module.exports = router;