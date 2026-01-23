import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../../core/utils/responsive_utils.dart';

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
    final maxWidth = ResponsiveUtils.getMaxWidth(context);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        border: Border(top: BorderSide(color: Colors.white12)),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.code, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: 12),
                Text(
                  'Logic Challenges',
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 12,
              children: _repos.map((r) {
                return TextButton(
                  onPressed: () => _open(r['url']!),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    foregroundColor: Theme.of(context).colorScheme.primary,
                  ),
                  child: Text(r['name']!),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
