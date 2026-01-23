import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logic_challenges/core/theme/app_theme.dart';
import 'package:logic_challenges/features/challenges/domain/language.dart';

class LanguageCard extends StatefulWidget {
  const LanguageCard({
    super.key,
    required this.language,
    required this.index,
    this.onTap,
  });

  final Language language;
  final int index;
  final VoidCallback? onTap;

  @override
  State<LanguageCard> createState() => _LanguageCardState();
}

class _LanguageCardState extends State<LanguageCard> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final lift = _pressed ? 0.0 : (_hovered ? 3.0 : 1.0);

    final borderColor = _hovered
        ? AppTheme.accent.withValues(alpha: 0.30)
        : Colors.white;

    final glowColor = AppTheme.accent.withValues(alpha: _hovered ? 0.10 : 0.06);

    final shadowOpacity = _hovered ? 0.55 : 0.45;

    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 280 + (widget.index * 35)),
      tween: Tween(begin: 0, end: 1),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 10),
            child: child,
          ),
        );
      },
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: GestureDetector(
          onTapDown: (_) => setState(() => _pressed = true),
          onTapUp: (_) => setState(() => _pressed = false),
          onTapCancel: () => setState(() => _pressed = false),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: widget.onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              curve: Curves.easeOut,
              transform: Matrix4.translationValues(0, -lift, 0),
              child: Ink(
                decoration: BoxDecoration(
                  color: AppTheme.surfaceAlt.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: borderColor, width: 1),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: shadowOpacity),
                      blurRadius: _hovered ? 26 : 18,
                      offset: const Offset(0, 12),
                    ),

                    BoxShadow(
                      color: glowColor,
                      blurRadius: 14,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isCompact = constraints.maxWidth < 300;
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color.fromARGB(
                            255,
                            255,
                            255,
                            255,
                          ).withValues(alpha: 0.35),
                          width: 1,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 4,
                                  height: isCompact ? 24 : 34,
                                  decoration: BoxDecoration(
                                    color: AppTheme.accent.withValues(
                                      alpha: _hovered ? 0.85 : 0.55,
                                    ),
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                ),
                                const SizedBox(width: 14),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        widget.language.label,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: isCompact ? 14 : 16,
                                          fontWeight: FontWeight.w700,
                                          color: AppTheme.text,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Desafios de lógica',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: isCompact ? 12 : 13,
                                          height: 1.2,
                                          color: AppTheme.text.withValues(
                                            alpha: 0.70,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: isCompact ? 8 : 12,
                                vertical: isCompact ? 6 : 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.accent.withValues(
                                  alpha: _hovered ? 0.14 : 0.10,
                                ),
                                borderRadius: BorderRadius.circular(999),
                                border: Border.all(
                                  color: AppTheme.accent.withValues(
                                    alpha: _hovered ? 0.34 : 0.22,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Explorar',
                                    style: GoogleFonts.jetBrainsMono(
                                      fontSize: isCompact ? 10 : 12,
                                      fontWeight: FontWeight.w600,
                                      color: AppTheme.accent,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    size: isCompact ? 16 : 18,
                                    color: AppTheme.accent,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
