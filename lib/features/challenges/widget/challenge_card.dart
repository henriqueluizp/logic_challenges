import 'package:flutter/material.dart';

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

  // Desativei o modo de depuração para evitar bordas vermelhas.
  static const bool _debugShowBorder = false;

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
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Icon(Icons.code, color: _kAccent),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          widget.challenge.title,
                          style: const TextStyle(
                            color: _kText,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Chip(
                          label: Text(
                            completed ? 'Concluído' : 'Pendente',
                            style: TextStyle(
                              color: completed ? Colors.white : _kText,
                            ),
                          ),
                          backgroundColor: completed
                              ? _kAccent
                              : const Color(0xFF1C2230),
                        ),
                      ],
                    ),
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
