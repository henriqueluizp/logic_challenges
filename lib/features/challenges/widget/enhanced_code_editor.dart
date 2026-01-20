import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';
import 'nesting_aware_code_controller.dart';

class EnhancedCodeEditor extends StatefulWidget {
  const EnhancedCodeEditor({
    super.key,
    this.initialText = '',
    this.readOnly = false,
    this.minLines = 8,
    this.maxLines = 20,
    this.onChanged,
  });

  final String initialText;
  final bool readOnly;
  final int minLines;
  final int maxLines;
  final ValueChanged<String>? onChanged;

  @override
  State<EnhancedCodeEditor> createState() => _EnhancedCodeEditorState();
}

class _EnhancedCodeEditorState extends State<EnhancedCodeEditor> {
  late NestingAwareCodeController _controller;
  late bool _readOnly;
  bool _showLineNumbers = true;

  @override
  void initState() {
    super.initState();
    _readOnly = widget.readOnly;
    _controller = NestingAwareCodeController(text: widget.initialText);
    _controller.addListener(() {
      widget.onChanged?.call(_controller.text);
      setState(() {}); // update line numbers
    });
  }

  @override
  void didUpdateWidget(covariant EnhancedCodeEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialText != widget.initialText &&
        widget.initialText != _controller.text) {
      _controller.text = widget.initialText;
    }
    if (oldWidget.readOnly != widget.readOnly) {
      setState(() => _readOnly = widget.readOnly);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = scheme.surfaceContainerHighest.withValues(alpha: 0.06);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // compact toolbar
        Row(
          children: [
            Expanded(
              child: Text('', style: Theme.of(context).textTheme.titleMedium),
            ),
            IconButton(
              tooltip: 'Copiar código',
              icon: const Icon(Icons.copy, size: 18),
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                await Clipboard.setData(ClipboardData(text: _controller.text));
                if (!mounted) return;
                messenger.showSnackBar(
                  const SnackBar(content: Text('Código copiado')),
                );
              },
            ),
            IconButton(
              tooltip: 'Alternar somente leitura',
              icon: Icon(_readOnly ? Icons.lock : Icons.lock_open, size: 18),
              onPressed: () => setState(() => _readOnly = !_readOnly),
            ),
            IconButton(
              tooltip: _showLineNumbers ? 'Ocultar linhas' : 'Mostrar linhas',
              icon: Icon(
                _showLineNumbers
                    ? Icons.format_list_numbered
                    : Icons.format_list_bulleted,
                size: 18,
              ),
              onPressed: () =>
                  setState(() => _showLineNumbers = !_showLineNumbers),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_showLineNumbers)
                Container(
                  width: 48,
                  padding: const EdgeInsets.only(top: 6, right: 8),
                  child: DefaultTextStyle(
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 12,
                      color: Colors.white38,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: List.generate(
                        (_controller.text.split('\n').length).clamp(1, 9999),
                        (i) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Text('${i + 1}'),
                        ),
                      ),
                    ),
                  ),
                ),
              Expanded(
                child: TextField(
                  controller: _controller,
                  minLines: widget.minLines,
                  maxLines: widget.maxLines,
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 13,
                    height: 1.4,
                    color: Colors.white70,
                  ),
                  decoration: const InputDecoration(border: InputBorder.none),
                  keyboardType: TextInputType.multiline,
                  readOnly: _readOnly,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
