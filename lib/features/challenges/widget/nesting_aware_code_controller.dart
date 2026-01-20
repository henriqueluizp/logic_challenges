import 'package:flutter/material.dart';

class NestingAwareCodeController extends TextEditingController {
  NestingAwareCodeController({
    String? text,
    List<Color>? palette,
    this.maxDepth = 6,
  }) : _palette = palette ?? _defaultPalette {
    if (text != null) this.text = text;
  }

  final List<Color> _palette;
  final int maxDepth;

  static final List<Color> _defaultPalette = [
    Colors.yellow.shade300,
    Colors.green.shade300,
    Colors.cyan.shade200,
    Colors.purple.shade200,
    Colors.orange.shade200,
    Colors.pink.shade200,
  ];

  Color _colorForDepth(int depth) {
    if (_palette.isEmpty) return Colors.white70;
    return _palette[depth % _palette.length];
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final baseStyle = style ?? const TextStyle();
    final children = <TextSpan>[];
    final textValue = text;

    final List<String> stack = [];

    final buffer = StringBuffer();
    void flushBuffer() {
      if (buffer.isEmpty) return;
      children.add(TextSpan(text: buffer.toString(), style: baseStyle));
      buffer.clear();
    }

    for (var i = 0; i < textValue.length; i++) {
      final ch = textValue[i];
      if (ch == '{' || ch == '[' || ch == '(') {
        flushBuffer();
        final depth = stack.length;
        stack.add(ch);
        final bracketStyle = baseStyle.copyWith(color: _colorForDepth(depth));
        children.add(TextSpan(text: ch, style: bracketStyle));
      } else if (ch == '}' || ch == ']' || ch == ')') {
        flushBuffer();
        if (stack.isNotEmpty) {
          stack.removeLast();

          final depth = stack.length;
          final bracketStyle = baseStyle.copyWith(color: _colorForDepth(depth));
          children.add(TextSpan(text: ch, style: bracketStyle));
        } else {
          children.add(TextSpan(text: ch, style: baseStyle));
        }
      } else {
        buffer.write(ch);
      }
    }

    flushBuffer();

    return TextSpan(style: baseStyle, children: children);
  }
}
