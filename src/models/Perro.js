const mongoose = require("mongoose");

const perroSchema = new mongoose.Schema({
    nombre: {
        type: String,
        required: true
    },

    raza: {
        type: String,
        required: true
    },

    edad: {
        type: Number,
        required: true
    },

    propietario: {
        type: mongoose.Schema.Types.ObjectId,
        ref: "Propietario",
        required: true
    }
});

module.exports = mongoose.model("Perro", perroSchema);