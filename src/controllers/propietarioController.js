const Propietario = require("../models/Propietario");

const obtenerPropietarios = async(req,res)=>{
    try{
        const propietarios = await Propietario.find();
        res.json(propietarios);
    }catch(error){
        res.status(500).json({mensaje:"Error"});
    }
};

const crearPropietario = async(req,res)=>{
    try{
        const propietario = new Propietario(req.body);

        await propietario.save();

        res.status(201).json(propietario);

    }catch(error){
        res.status(500).json({mensaje:"Error"});
    }
};

module.exports = {
    obtenerPropietarios,
    crearPropietario
};