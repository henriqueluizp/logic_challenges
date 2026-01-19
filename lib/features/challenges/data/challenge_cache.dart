import 'dart:convert';

import 'package:hive/hive.dart';

import '../domain/challenge.dart';
import '../domain/language.dart';

class ChallengeCache {
  ChallengeCache(this._box);

  static const String _languagesKey = 'languages';
  static const String _challengesKeyPrefix = 'challenges_';

  final Box<String> _box;

  static Future<ChallengeCache> open() async {
    final box = await Hive.openBox<String>('challenge_cache');
    return ChallengeCache(box);
  }

  List<Language>? getLanguages() {
    final raw = _box.get(_languagesKey);
    if (raw == null) {
      return null;
    }

    final data = jsonDecode(raw) as List<dynamic>;
    return data
        .map((item) => Language.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveLanguages(List<Language> languages) {
    final payload = jsonEncode(languages.map((item) => item.toJson()).toList());
    return _box.put(_languagesKey, payload);
  }

  List<Challenge>? getChallenges(String languageId) {
    final raw = _box.get('$_challengesKeyPrefix$languageId');
    if (raw == null) {
      return null;
    }

    final data = jsonDecode(raw) as List<dynamic>;
    return data
        .map((item) => Challenge.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveChallenges(String languageId, List<Challenge> challenges) {
    final payload =
        jsonEncode(challenges.map((item) => item.toJson()).toList());
    return _box.put('$_challengesKeyPrefix$languageId', payload);
  }
}
