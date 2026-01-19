import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/challenges/domain/challenge_repository.dart';
import 'features/home/presentation/home_page.dart';

class LogicChallengesApp extends StatelessWidget {
  const LogicChallengesApp({super.key, required this.repository});

  final ChallengeRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Logic Challenges',
      theme: AppTheme.dark(),
      home: HomePage(repository: repository),
    );
  }
}
