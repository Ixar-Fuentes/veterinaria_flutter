import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:3000';

  static Future<List<dynamic>> obtenerPerros() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/perros'),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Error al obtener perros');
    }
  }
}