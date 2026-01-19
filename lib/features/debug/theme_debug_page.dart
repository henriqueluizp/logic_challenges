import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class ThemeDebugPage extends StatelessWidget {
  const ThemeDebugPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Theme debug — explicit colors')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),

            // Card with explicit color and visible border
            Card(
              color: AppTheme.surface,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.red.shade400, width: 2),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Card (color set on widget, border forced red)',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // TextField with explicit fill and border color
            const Text('TextField (fill + border set on widget)'),
            const SizedBox(height: 8),
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: AppTheme.surfaceAlt,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Colors.orange.shade400,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Colors.orange.shade400,
                    width: 2,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Buttons with explicit styles
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.purple.shade300, width: 2),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {},
                    child: const Text('Outlined'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.accent,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    onPressed: () {},
                    child: const Text('Elevated'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Chip with explicit background
            Wrap(
              spacing: 8,
              children: [
                Chip(
                  backgroundColor: Colors.green.shade400,
                  label: const Text('Chip (green)'),
                ),
                Chip(
                  backgroundColor: AppTheme.accentMuted,
                  label: const Text('Chip (accentMuted)'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Container to show scaffold background possibility
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: AppTheme.background,
                border: Border.all(color: Colors.blue.shade300, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Container with explicit background and border',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
