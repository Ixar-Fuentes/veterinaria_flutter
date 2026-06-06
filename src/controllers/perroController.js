const Perro = require("../models/Perro");

const obtenerPerros = async(req,res)=>{
    try{

        const perros = await Perro.find()
            .populate("propietario");

        res.json(perros);

    }catch(error){
        res.status(500).json({
            mensaje:"Error"
        });
    }
};

const crearPerro = async(req,res)=>{
    try{

        const perro = new Perro(req.body);

        await perro.save();

        res.status(201).json(perro);

    }catch(error){
        res.status(500).json({
            mensaje:"Error"
        });
    }
};

module.exports = {
    obtenerPerros,
    crearPerro
};