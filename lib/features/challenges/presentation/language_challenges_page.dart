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
    final padding = Responsive.horizontalPadding(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text(widget.language.label)),
      body: AppBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 920,
                    minHeight: constraints.maxHeight,
                  ),
                  child: Padding(
                    padding: padding,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _HeaderCard(language: widget.language),
                        const SizedBox(height: 24),
                        Expanded(
                          child: FutureBuilder<List<Challenge>>(
                            future: _challengesFuture,
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }
                              if (snapshot.hasError) {
                                return const Text(
                                  'Nao foi possivel carregar os desafios desta linguagem.',
                                );
                              }

                              final challenges = snapshot.data ?? [];
                              if (challenges.isEmpty) {
                                return const Text('Nenhum desafio encontrado.');
                              }

                              return ListView.separated(
                                itemCount: challenges.length,
                                separatorBuilder: (context, index) =>
                                    const SizedBox(height: 12),
                                itemBuilder: (context, index) {
                                  final challenge = challenges[index];
                                  return ChallengeCard(
                                    challenge: challenge,
                                    onTap: () async {
                                      final updated =
                                          await Navigator.of(
                                            context,
                                          ).push<bool>(
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  ChallengeDetailPage(
                                                    repository:
                                                        widget.repository,
                                                    challenge: challenge,
                                                  ),
                                            ),
                                          );
                                      if (updated == true && mounted) {
                                        setState(_loadChallenges);
                                      }
                                    },
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.language});

  final Language language;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: scheme.surface,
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
