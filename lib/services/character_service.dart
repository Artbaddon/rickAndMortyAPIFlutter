import 'package:dio/dio.dart';
import '../models/character.dart';

class CharacterService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://rickandmortyapi.com/api/',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  Future<List<Character>> fetchCharacters({int limit = 20}) async {
    try {
      final response =
          await _dio.get('character', queryParameters: {'limit': limit});

      if (response.statusCode == 200) {
        final List<dynamic> results = response.data['results'];

        final List<Future<Character>> characterFutures =
            results.map((character) async {
          final characterResponse = await _dio.get(character['url']);
          return Character.fromJson(characterResponse.data);
        }).toList();

        final List<Character> characters = await Future.wait(characterFutures);
        return characters;
      } else {
        throw Exception('Fail to load characters');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception('Error: ${e.response!.statusCode}');
      } else {
        throw Exception('Network error: ${e.message}');
      }
    }
  }

  Future<Character> fetchCharacterById(int id) async {
    try {
      final response = await _dio.get('character/$id');

      if (response.statusCode == 200) {
        return Character.fromJson(response.data);
      } else {
        throw Exception('Failed to load Character');
      }
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception('Error: ${e.response!.statusCode}');
      } else {
        throw Exception('Network error: ${e.message}');
      }
    }
  }
}
