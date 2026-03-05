import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/university_model.dart';

class UniversityService {
  static Future<List<University>> getUniversities(String country) async {
    final response = await http.get(
        Uri.parse("https://adamix.net/proxy.php?country=$country"));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => University.fromJson(e)).toList();
    }
    return [];
  }
}