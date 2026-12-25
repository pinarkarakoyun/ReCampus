import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Henüz yazılmamış ekranlar için geçici gövde. [children] yalnızca diğer
/// ekranlara geçişi denemek içindir. Son ekran da yazılınca bu dosya silinir.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({
    super.key,
    required this.title,
    required this.requirements,
    this.actions,
    this.children = const [],
  });

  final String title;

  /// Bu ekranda karşılanacak gereksinimler, ör. 'FR-20, FR-21'.
  final String requirements;
  final List<Widget>? actions;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Coming soon · $requirements',
            style: const TextStyle(color: AppColors.textMuted),
          ),
          const SizedBox(height: 16),
          for (final child in children)
            Padding(padding: const EdgeInsets.only(bottom: 12), child: child),
        ],
      ),
    );
  }
}
