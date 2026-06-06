const mongoose = require("mongoose");

const historialSchema = new mongoose.Schema({

    perro: {
        type: mongoose.Schema.Types.ObjectId,
        ref: "Perro",
        required: true
    },

    fecha: {
        type: Date,
        default: Date.now
    },

    peso: Number,

    diagnostico: {
        type: String,
        required: true
    },

    tratamiento: String,

    observaciones: String

});

module.exports = mongoose.model("Historial", historialSchema);