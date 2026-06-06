const mongoose = require("mongoose");

const propietarioSchema = new mongoose.Schema({
    nombre: {
        type: String,
        required: true
    },
    telefono: String,
    direccion: String,
    correo: String
});

module.exports = mongoose.model("Propietario", propietarioSchema);