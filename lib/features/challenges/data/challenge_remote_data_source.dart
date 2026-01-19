import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../../core/config/app_config.dart';
import '../domain/challenge.dart';
import '../domain/language.dart';

class ChallengeRemoteDataSource {
  ChallengeRemoteDataSource({
    required http.Client client,
    String? baseUrl,
  })  : _client = client,
        _baseUrl = baseUrl ?? AppConfig.challengeBaseUrl;

  final http.Client _client;
  final String _baseUrl;

  Future<List<Language>> fetchLanguages() async {
    final uri = Uri.parse('$_baseUrl/languages.json');
    final response = await _client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to load languages');
    }

    final data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((item) => Language.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Challenge>> fetchChallenges(String languageId) async {
    final uri = Uri.parse('$_baseUrl/challenges/$languageId.json');
    final response = await _client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Failed to load challenges');
    }

    final data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((item) => Challenge.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
