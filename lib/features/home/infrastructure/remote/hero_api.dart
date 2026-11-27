import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:superhero/features/home/infrastructure/remote/hero_dto.dart';

class HeroApi {
  final String baseUrl =
      'https://www.superheroapi.com/api.php/f274286a22873ec9fc7a5782940f7ca2/search';

  Future<List<HeroDto>> searchHeroes(String query) async {
    final Uri url = Uri.parse('$baseUrl/$query');
    final http.Response response = await http.get(url);

    if (response.statusCode == HttpStatus.ok) {
      final wrapper = jsonDecode(response.body);
      final List jsons = wrapper['results'];
      return jsons.map((json) => HeroDto.fromJson(json)).toList();
    }

    throw Exception('Failed to search heroes');
  }
}
