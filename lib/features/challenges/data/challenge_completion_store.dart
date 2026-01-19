import 'package:hive/hive.dart';

class ChallengeCompletionStore {
  ChallengeCompletionStore(this._box);

  final Box<bool> _box;

  static Future<ChallengeCompletionStore> open() async {
    final box = await Hive.openBox<bool>('challenge_progress');
    return ChallengeCompletionStore(box);
  }

  bool? getSync(String challengeId) {
    return _box.get(challengeId);
  }

  Future<void> setCompleted(String challengeId, bool value) {
    return _box.put(challengeId, value);
  }
}
