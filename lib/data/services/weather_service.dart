import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  static Future<Weather?> getWeather({String city = "Santo Domingo"}) async {
    try {
      final url = "https://wttr.in/${Uri.encodeComponent(city)}?format=j1";
      final response = await http.get(Uri.parse(url));

      if (response.statusCode != 200) return null;

      final data = jsonDecode(response.body);
      final current = data['current_condition'][0];

      return Weather(
        temp: double.tryParse(current['temp_C']) ?? 0,
        description: current['weatherDesc'][0]['value'] ?? '',
        icon: "c", // wttr.in no da iconos directos; podemos usar un default
      );
    } catch (e) {
      print("Error al obtener clima: $e");
      return null;
    }
  }
}