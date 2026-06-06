import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'detalle_perro_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List perros = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarPerros();
  }

  Future<void> cargarPerros() async {
    setState(() {
      cargando = true;
    });

    try {
      final data = await ApiService.obtenerPerros();

      setState(() {
        perros = data;
        cargando = false;
      });
    } catch (e) {
      setState(() {
        cargando = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al cargar perros: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Clínica Veterinaria"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: cargarPerros,
          )
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: const [
            DrawerHeader(
              child: Text(
                "Menú",
                style: TextStyle(fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Propietarios"),
            ),
            ListTile(
              leading: Icon(Icons.pets),
              title: Text("Registrar Perro"),
            ),
          ],
        ),
      ),
      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : perros.isEmpty
              ? const Center(child: Text("No hay perros registrados"))
              : ListView.builder(
                  itemCount: perros.length,
                  itemBuilder: (context, index) {
                    final perro = perros[index];

                    return Card(
                      margin: const EdgeInsets.all(10),
                      child: ListTile(
                        leading: const Icon(
                          Icons.pets,
                          size: 40,
                        ),
                        title: Text(perro['nombre'] ?? 'Sin nombre'),
                        subtitle: Text(
                          "Raza: ${perro['raza'] ?? 'Sin raza'}",
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetallePerroScreen(
                                perro: perro,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
    );
  }
}