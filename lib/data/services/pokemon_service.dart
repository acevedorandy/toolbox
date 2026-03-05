import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon_model.dart';

class PokemonService {
  static Future<Pokemon?> getPokemon(String name) async {
    final response = await http.get(
        Uri.parse("https://pokeapi.co/api/v2/pokemon/$name"));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Pokemon.fromJson(data);
    }
    return null;
  }
}