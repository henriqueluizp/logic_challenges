import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/responsive/responsive.dart';
import '../../../core/theme/app_background.dart';
import '../domain/challenge.dart';
import '../domain/challenge_repository.dart';

class ChallengeDetailPage extends StatefulWidget {
  const ChallengeDetailPage({
    super.key,
    required this.challenge,
    required this.repository,
  });

  final Challenge challenge;
  final ChallengeRepository repository;

  @override
  State<ChallengeDetailPage> createState() => _ChallengeDetailPageState();
}

class _ChallengeDetailPageState extends State<ChallengeDetailPage> {
  final TextEditingController _controller = TextEditingController();
  bool _showSolution = false;
  bool _isCompleted = false;

  @override
  void initState() {
    super.initState();
    _isCompleted = widget.challenge.isCompleted;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.horizontalPadding(context);
    final challenge = widget.challenge;
    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text(challenge.title)),
      body: AppBackground(
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: Center(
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
                          _ChallengeHeader(challenge: challenge),
                          const SizedBox(height: 24),
                          Text(
                            'Seu coóigo',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _controller,
                            minLines: 10,
                            maxLines: 18,
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 13,
                              height: 1.4,
                              color: Colors.white54,
                            ),
                            decoration: const InputDecoration(
                              hintText: 'Escreva sua solucao aqui...',
                              contentPadding: EdgeInsets.all(16),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              OutlinedButton(
                                onPressed: () {
                                  Navigator.of(context).pop(false);
                                },
                                child: const Text('Voltar aos desafios'),
                              ),
                              const SizedBox(width: 12),
                              OutlinedButton(
                                onPressed: () {
                                  setState(() {
                                    _showSolution = !_showSolution;
                                  });
                                },
                                child: Text(
                                  _showSolution
                                      ? 'Ocultar solucao'
                                      : 'Mostrar solucao',
                                ),
                              ),
                              const Spacer(),
                              ElevatedButton(
                                onPressed: _isCompleted
                                    ? null
                                    : () async {
                                        await widget.repository.setCompleted(
                                          widget.challenge.id,
                                          true,
                                        );
                                        if (!mounted) {
                                          return;
                                        }
                                        setState(() {
                                          _isCompleted = true;
                                        });
                                        Navigator.of(context).pop(true);
                                      },
                                child: Text(
                                  _isCompleted
                                      ? 'Concluido'
                                      : 'Marcar como concluido',
                                ),
                              ),
                            ],
                          ),
                          if (_showSolution) ...[
                            const SizedBox(height: 16),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Theme.of(
                                  context,
                                ).colorScheme.surfaceVariant.withOpacity(0.9),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: SelectableText(
                                challenge.solution.replaceAll('\\n', '\n'),
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 13,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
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

class _ChallengeHeader extends StatelessWidget {
  const _ChallengeHeader({required this.challenge});

  final Challenge challenge;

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
            challenge.title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: scheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'Nivel: ${challenge.level.labelPt}',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              const SizedBox(width: 12),
              if (challenge.isCompleted)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primary.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'Concluido',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(challenge.description),
        ],
      ),
    );
  }
}
