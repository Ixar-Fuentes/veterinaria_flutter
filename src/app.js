const express = require("express");
const cors = require("cors");

const perroRoutes = require("./routes/perro");
const propietarioRoutes = require("./routes/propietario");
const historialRoutes = require("./routes/historial");

const app = express();

app.use(cors());
app.use(express.json());

app.use("/api/perros", perroRoutes);
app.use("/api/propietarios", propietarioRoutes);
app.use("/api/historial", historialRoutes);

module.exports = app;