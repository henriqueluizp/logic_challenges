import 'package:flutter/material.dart';

import '../../../core/responsive/responsive.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../challenges/domain/challenge_repository.dart';
import '../../challenges/domain/language.dart';
import '../../challenges/presentation/language_challenges_page.dart';
import '../widget/language_card.dart';
import '../../footer/footer_full_width.dart';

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
    final maxWidth = ResponsiveUtils.getMaxWidth(context);
    final gridColumns = ResponsiveUtils.getGridColumns(context);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text('Logic Challenges'),
        backgroundColor: Theme.of(context).colorScheme.background,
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
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween, // Footer ao final
          children: [
            Expanded(
              child: FutureBuilder<List<Language>>(
                future: _languagesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return const Center(
                      child: Text('Não foi possível carregar linguagens.'),
                    );
                  }

                  final languages = snapshot.data ?? [];
                  if (languages.isEmpty) {
                    return const Center(
                      child: Text('Nenhuma linguagem disponível.'),
                    );
                  }

                  return SingleChildScrollView(
                    child: Padding(
                      padding: padding,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          _HeroSection(totalLanguages: languages.length),
                          const SizedBox(height: 30),
                          Text(
                            'Linguagens disponíveis',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 30),
                          ConstrainedBox(
                            constraints: BoxConstraints(maxWidth: maxWidth),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              padding: EdgeInsets.zero,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: gridColumns,
                                    crossAxisSpacing: 16,
                                    mainAxisSpacing: 16,
                                    childAspectRatio: gridColumns > 2
                                        ? 3.5
                                        : 3.5,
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
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const FooterFullWidth(),
          ],
        ),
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
    return Center(
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          spacing: 20,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Treine lógica com desafios reais.',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const Text(
              'Sem dicas prontas. Sem respostas automáticas. Só raciocínio puro.',
            ),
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
      ),
    );
  }
}
