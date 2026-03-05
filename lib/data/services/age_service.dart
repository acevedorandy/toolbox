import 'dart:convert';
import 'package:http/http.dart' as http;

class AgeService {
  // Debe ser static para poder llamarlo sin instanciar la clase
  static Future<int?> getAge(String name) async {
    try {
      final url = Uri.parse("https://api.agify.io/?name=$name");
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['age']; // retorna la edad
      }
    } catch (e) {
      print("Error al predecir edad: $e");
    }
    return null;
  }
}