import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/wordpress_post_model.dart';

class WordpressService {
  static Future<List<WordpressPost>> getPosts() async {
    final response = await http.get(
        Uri.parse("https://techcrunch.com/wp-json/wp/v2/posts?per_page=3"));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => WordpressPost.fromJson(e)).toList();
    }
    return [];
  }
}