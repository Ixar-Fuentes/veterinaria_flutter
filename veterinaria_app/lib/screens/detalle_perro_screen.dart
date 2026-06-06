import 'package:flutter/material.dart';

class DetallePerroScreen extends StatelessWidget {
  final Map perro;

  const DetallePerroScreen({
    super.key,
    required this.perro,
  });

  @override
  Widget build(BuildContext context) {
    final propietario = perro['propietario'];

    return Scaffold(
      appBar: AppBar(
        title: Text(perro['nombre'] ?? 'Detalle del paciente'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Icon(Icons.pets, size: 80),
                ),
                const SizedBox(height: 20),
                Text("Nombre: ${perro['nombre'] ?? ''}"),
                Text("Raza: ${perro['raza'] ?? ''}"),
                Text("Edad: ${perro['edad'] ?? ''} años"),
                const SizedBox(height: 20),
                const Text(
                  "Datos del propietario",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 10),
                Text("Nombre: ${propietario?['nombre'] ?? ''}"),
                Text("Teléfono: ${propietario?['telefono'] ?? ''}"),
                Text("Dirección: ${propietario?['direccion'] ?? ''}"),
                Text("Correo: ${propietario?['correo'] ?? ''}"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}