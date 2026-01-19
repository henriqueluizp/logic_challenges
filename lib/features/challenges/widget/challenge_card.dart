import 'package:flutter/material.dart';

// Avoid referencing the global theme here. Use local color tokens so the
// widget is self-contained and won't trigger theme-related warnings in tests.
import '../domain/challenge.dart';

class ChallengeCard extends StatefulWidget {
  const ChallengeCard({super.key, required this.challenge, this.onTap});

  final Challenge challenge;
  final VoidCallback? onTap;

  @override
  State<ChallengeCard> createState() => _ChallengeCardState();
}

class _ChallengeCardState extends State<ChallengeCard> {
  bool _hovered = false;
  bool _pressed = false;

  // Local color tokens (copied from the previous theme values).
  static const Color _kText = Color(0xFFE6EAF2);
  static const Color _kAccent = Color(0xFF62D2B2);

  // Toggle this to `true` to visually debug whether the border is being
  // painted. Set back to `false` after verification.
  // Enable visible debug border so we can verify the border is actually drawn.
  // Set to `false` after verification.
  static const bool _debugShowBorder = true;

  @override
  Widget build(BuildContext context) {
    final completed = widget.challenge.isCompleted;

    final lift = _pressed ? 0.0 : (_hovered ? 2.5 : 1.0);

    // Border: accent @ ~30% when hovered, otherwise subtle white (10%).
    final borderColor = _hovered
        ? const Color(0x4D62D2B2) // accent @ ~30%
        : (_debugShowBorder
              ? const Color(0xFFFF0044)
              : const Color(0x1AFFFFFF));

    // Glow color: accent at 10%/6% (hex alpha used to avoid withOpacity)
    final glowColor = _hovered
        ? const Color(0x1A62D2B2)
        : const Color(0x0F62D2B2);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOut,
            transform: Matrix4.translationValues(0, -lift, 0),
            // leave a small outer margin during debug so the border isn't
            // accidentally clipped by parent layouts
            margin: const EdgeInsets.all(_debugShowBorder ? 6.0 : 0.0),
            child: Ink(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                // surfaceAlt @ ~94% alpha
                color: const Color(0xF01C2230),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _debugShowBorder
                      ? const Color(0xFFFF0044)
                      : borderColor,
                  width: _debugShowBorder ? 3.0 : 1.0,
                ),
                boxShadow: [
                  // Depth shadow (black with varying alpha)
                  BoxShadow(
                    color: _hovered
                        ? const Color(0x8C000000)
                        : const Color(0x73000000),
                    blurRadius: _hovered ? 24 : 16,
                    offset: const Offset(0, 10),
                  ),

                  // Glow tech sutil
                  BoxShadow(color: glowColor, blurRadius: 14, spreadRadius: 1),
                ],
              ),
              child: Row(
                children: [
                  // Ícone com ring
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      // accentMuted @ ~85%
                      color: const Color(0xDD1B2A2A),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0x2E62D2B2), // accent @ ~18%
                        width: 1,
                      ),
                    ),
                    child: Icon(
                      completed ? Icons.check_rounded : Icons.code_rounded,
                      size: 18,
                      color: _kAccent,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Text(
                      widget.challenge.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: _kText,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Badge status
                  if (completed)
                    _Pill(
                      text: 'Concluído',
                      bg: const Color(0x2462D2B2), // accent @ ~14%
                      border: const Color(0x4762D2B2), // accent @ ~28%
                      fg: _kAccent,
                    )
                  else
                    _Pill(
                      text: widget.challenge.level.labelPt,
                      bg: const Color(0xB3151922), // surface @ ~70%
                      border: const Color(0x1AFFFFFF), // white @ 10%
                      fg: const Color(0xD9E6EAF2), // text @ 85%
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.text,
    required this.bg,
    required this.border,
    required this.fg,
  });

  final String text;
  final Color bg;
  final Color border;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border, width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: fg),
      ),
    );
  }
}
