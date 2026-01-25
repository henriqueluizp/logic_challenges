import 'package:flutter/material.dart';

import '../../../core/responsive/responsive.dart';
import '../../../core/theme/app_background.dart';
import '../domain/challenge.dart';
import '../widget/challenge_card.dart';
import '../domain/challenge_repository.dart';
import '../domain/language.dart';
import 'challenge_detail_page.dart';

class LanguageChallengesPage extends StatefulWidget {
  const LanguageChallengesPage({
    super.key,
    required this.repository,
    required this.language,
  });

  final ChallengeRepository repository;
  final Language language;

  @override
  State<LanguageChallengesPage> createState() => _LanguageChallengesPageState();
}

class _LanguageChallengesPageState extends State<LanguageChallengesPage> {
  late Future<List<Challenge>> _challengesFuture;

  @override
  void initState() {
    super.initState();
    _loadChallenges();
  }

  void _loadChallenges() {
    _challengesFuture = widget.repository.getChallenges(widget.language.id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text(widget.language.label),
        backgroundColor: Theme.of(context).colorScheme.background,
        elevation: 0,
      ),
      body: AppBackground(
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 920),
              child: Padding(
                padding: Responsive.horizontalPadding(context),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HeaderCard(language: widget.language),
                    const SizedBox(height: 24),
                    Expanded(
                      child: ChallengesList(
                        challengesFuture: _challengesFuture,
                        onChallengeUpdated: _loadChallenges,
                        repository: widget.repository,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class HeaderCard extends StatelessWidget {
  const HeaderCard({required this.language, super.key});

  final Language language;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Desafios em ${language.label}',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          const Text('Escolha um desafio e resolva no seu ritmo.'),
        ],
      ),
    );
  }
}

class ChallengesList extends StatelessWidget {
  const ChallengesList({
    required this.challengesFuture,
    required this.onChallengeUpdated,
    required this.repository,
    super.key,
  });

  final Future<List<Challenge>> challengesFuture;
  final VoidCallback onChallengeUpdated;
  final ChallengeRepository repository;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Challenge>>(
      future: challengesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return const Center(
            child: Text(
              'Não foi possível carregar os desafios desta linguagem.',
            ),
          );
        }

        final challenges = snapshot.data ?? [];
        if (challenges.isEmpty) {
          return const Center(child: Text('Nenhum desafio encontrado.'));
        }

        return ListView.builder(
          itemCount: challenges.length,
          itemBuilder: (context, index) {
            final challenge = challenges[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: ChallengeCard(
                challenge: challenge,
                onTap: () async {
                  final updated = await Navigator.of(context).push<bool>(
                    MaterialPageRoute(
                      builder: (_) => ChallengeDetailPage(
                        repository: repository,
                        challenge: challenge,
                      ),
                    ),
                  );
                  if (updated == true) {
                    onChallengeUpdated();
                  }
                },
              ),
            );
          },
        );
      },
    );
  }
}
