import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/disney_character.dart';

class DisneyService {
  static const String baseUrl =
      'https://api.disneyapi.dev/character';

  Future<List<DisneyCharacter>> getCharacters() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List data = jsonData['data'];

      return data
          .map((e) => DisneyCharacter.fromJson(e))
          .toList();
    } else {
      throw Exception('Gagal mengambil data Disney');
    }
  }
}
