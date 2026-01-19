import 'challenge.dart';
import 'language.dart';

abstract class ChallengeRepository {
  Future<List<Language>> getLanguages();
  Future<List<Challenge>> getChallenges(String languageId);
  Future<void> setCompleted(String challengeId, bool value);
}
