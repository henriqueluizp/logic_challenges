import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;

import 'app.dart';
import 'features/challenges/data/challenge_cache.dart';
import 'features/challenges/data/challenge_completion_store.dart';
import 'features/challenges/data/challenge_remote_data_source.dart';
import 'features/challenges/data/challenge_repository_impl.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  final cache = await ChallengeCache.open();
  final completionStore = await ChallengeCompletionStore.open();
  final remote = ChallengeRemoteDataSource(client: http.Client());
  final repository = ChallengeRepositoryImpl(remote, cache, completionStore);

  runApp(LogicChallengesApp(repository: repository));
}
