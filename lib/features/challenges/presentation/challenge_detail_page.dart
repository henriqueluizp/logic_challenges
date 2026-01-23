import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widget/enhanced_code_editor.dart';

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
  bool _showSolution = false;
  bool _isCompleted = false;
  bool _isStarted = false;
  int _elapsedSeconds = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _isCompleted = widget.challenge.isCompleted;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    setState(() {
      _isStarted = true;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _elapsedSeconds++;
      });
    });
  }

  void _stopTimer() {
    _timer?.cancel();
    setState(() {
      _showSolution = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final padding = Responsive.horizontalPadding(context);
    final challenge = widget.challenge;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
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
                          if (!_isStarted)
                            Stack(
                              children: [
                                _buildBlurredContent(context),
                                Positioned.fill(
                                  child: Center(
                                    child: ElevatedButton(
                                      onPressed: _startTimer,
                                      child: const Text('Iniciar'),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          else
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tempo decorrido: ${_elapsedSeconds}s',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 12),
                                const EnhancedCodeEditor(
                                  minLines: 10,
                                  maxLines: 18,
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
                                    ElevatedButton(
                                      onPressed: _stopTimer,
                                      child: const Text(
                                        'Parar e exibir solução',
                                      ),
                                    ),
                                    const Spacer(),
                                    ElevatedButton(
                                      onPressed: _isCompleted
                                          ? null
                                          : () async {
                                              final navigator = Navigator.of(
                                                context,
                                              );
                                              await widget.repository
                                                  .setCompleted(
                                                    widget.challenge.id,
                                                    true,
                                                  );
                                              if (!mounted) {
                                                return;
                                              }
                                              setState(() {
                                                _isCompleted = true;
                                              });
                                              navigator.pop(true);
                                            },
                                      child: Text(
                                        _isCompleted
                                            ? 'Concluído'
                                            : 'Marcar como concluído',
                                      ),
                                    ),
                                  ],
                                ),
                                if (_showSolution)
                                  SolutionSection(solution: challenge.solution),
                              ],
                            ),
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

  Widget _buildBlurredContent(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Container(
          color: Colors.black.withOpacity(0.1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Seu código', style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 12),
              const EnhancedCodeEditor(minLines: 10, maxLines: 18),
            ],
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
                  color: scheme.surfaceContainerHighest,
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
                    color: scheme.primary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'concluído',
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

class SolutionSection extends StatelessWidget {
  const SolutionSection({super.key, required this.solution});

  final String solution;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(
              context,
            ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(12),
          ),
          child: SelectableText(
            solution.replaceAll('\\n', '\n'),
            style: GoogleFonts.jetBrainsMono(fontSize: 13, height: 1.4),
          ),
        ),
      ],
    );
  }
}
