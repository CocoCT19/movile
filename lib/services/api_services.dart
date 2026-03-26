import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiServices {

  static Future<Map<String, dynamic>> getRecipes() async {

    final res = await http.get(
      Uri.parse('https://dummyjson.com/recipes'),
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Error cargando recetas");
    }
  }

  static Future<List> searchRecipes(String buscar) async {

    final res = await http.get(
      Uri.parse('https://dummyjson.com/recipes/search?q=$buscar'),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return data['recipes'];
    } else {
      throw Exception("Error en búsqueda");
    }
  }

}