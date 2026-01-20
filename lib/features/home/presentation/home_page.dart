import 'package:flutter/material.dart';

import '../../../core/responsive/responsive.dart';
import '../../../core/theme/app_background.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../../challenges/domain/challenge_repository.dart';
import '../../challenges/domain/language.dart';
import '../../challenges/presentation/language_challenges_page.dart';
import '../widget/language_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.repository});

  final ChallengeRepository repository;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Language>> _languagesFuture;

  @override
  void initState() {
    super.initState();
    _languagesFuture = widget.repository.getLanguages();
  }

  void _openLanguage(Language language) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LanguageChallengesPage(
          repository: widget.repository,
          language: language,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.horizontalPadding(context);
    final isDesktop = Responsive.isDesktop(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Logic Challenges'),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text('Beta'),
          ),
        ],
      ),
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: padding,
            child: FutureBuilder<List<Language>>(
              future: _languagesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Text('Nao foi possivel carregar linguagens.');
                }

                final languages = snapshot.data ?? [];
                if (languages.isEmpty) {
                  return const Text('Nenhuma linguagem disponivel.');
                }

                final gridColumns = isDesktop ? 3 : 2;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeroSection(totalLanguages: languages.length),
                    const SizedBox(height: 32),
                    Text(
                      'Linguagens disponiveis',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: gridColumns,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 2.5,
                        ),
                        itemCount: languages.length,
                        itemBuilder: (context, index) {
                          final language = languages[index];
                          return LanguageCard(
                            language: language,
                            index: index,
                            onTap: () => _openLanguage(language),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 24),
                    const FooterFullWidth(),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class FooterFullWidth extends StatelessWidget {
  const FooterFullWidth({super.key});

  static const _repos = [
    {
      'name': 'logic_challenges',
      'url': 'https://github.com/henriqueluizp/logic_challenges',
    },
    {
      'name': 'challenge_bank',
      'url': 'https://github.com/henriqueluizp/challenge_bank',
    },
  ];

  Future<void> _open(String url) async {
    try {
      await launchUrlString(url, webOnlyWindowName: '_blank');
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final width = MediaQuery.of(context).size.width;
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          Container(height: 1, color: Colors.white12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: width > 1200 ? 1200 : width,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Icon(Icons.code, color: scheme.primary),
                        const SizedBox(width: 12),
                        Text(
                          'Logic Challenges',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                  Wrap(
                    spacing: 12,
                    children: _repos.map((r) {
                      return TextButton(
                        onPressed: () => _open(r['url']!),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          foregroundColor: scheme.primary,
                        ),
                        child: Text(r['name']!),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  const _HeroSection({required this.totalLanguages});

  final int totalLanguages;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Treine logica com desafios reais.',
            style: Theme.of(context).textTheme.displaySmall,
          ),
          const SizedBox(height: 12),
          const Text(
            'Sem dicas prontas. Sem respostas automaticas. So raciocinio puro.',
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              Chip(label: Text('$totalLanguages linguagens')),
              const Chip(label: Text('Desafios curtos e objetivos')),
              const Chip(label: Text('Evolução por nível')),
            ],
          ),
        ],
      ),
    );
  }
}
