const Historial = require("../models/Historial");

const obtenerHistorialPorPerro = async(req,res)=>{
    try{

        const historial = await Historial.find({
            perro:req.params.id
        });

        res.json(historial);

    }catch(error){
        res.status(500).json({
            mensaje:"Error"
        });
    }
};

const crearHistorial = async(req,res)=>{
    try{

        const historial = new Historial(req.body);

        await historial.save();

        res.status(201).json(historial);

    }catch(error){
        res.status(500).json({
            mensaje:"Error"
        });
    }
};

module.exports = {
    obtenerHistorialPorPerro,
    crearHistorial
};