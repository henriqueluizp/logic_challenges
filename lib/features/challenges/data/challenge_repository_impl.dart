import '../domain/challenge.dart';
import '../domain/challenge_repository.dart';
import '../domain/language.dart';
import 'challenge_cache.dart';
import 'challenge_completion_store.dart';
import 'challenge_remote_data_source.dart';

class ChallengeRepositoryImpl implements ChallengeRepository {
  ChallengeRepositoryImpl(this._remote, this._cache, this._completionStore);

  final ChallengeRemoteDataSource _remote;
  final ChallengeCache _cache;
  final ChallengeCompletionStore _completionStore;

  @override
  Future<List<Language>> getLanguages() async {
    try {
      final languages = await _remote.fetchLanguages();
      await _cache.saveLanguages(languages);
      return languages;
    } catch (_) {
      final cached = _cache.getLanguages();
      if (cached != null) {
        return cached;
      }
      rethrow;
    }
  }

  @override
  Future<List<Challenge>> getChallenges(String languageId) async {
    try {
      final challenges = await _remote.fetchChallenges(languageId);
      await _cache.saveChallenges(languageId, challenges);
      return _mergeCompletion(challenges);
    } catch (_) {
      final cached = _cache.getChallenges(languageId);
      if (cached != null) {
        return _mergeCompletion(cached);
      }
      rethrow;
    }
  }

  @override
  Future<void> setCompleted(String challengeId, bool value) {
    return _completionStore.setCompleted(challengeId, value);
  }

  List<Challenge> _mergeCompletion(List<Challenge> challenges) {
    return challenges.map((challenge) {
      final localValue = _completionStore.getSync(challenge.id);
      if (localValue == null || localValue == challenge.isCompleted) {
        return challenge;
      }
      return challenge.copyWith(isCompleted: localValue);
    }).toList();
  }
}
