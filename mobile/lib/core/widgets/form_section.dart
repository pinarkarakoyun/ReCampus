import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Başlığı, isteğe bağlı notu ve yardım metni olan form bölümü.
class FormSection extends StatelessWidget {
  const FormSection({
    super.key,
    required this.label,
    required this.child,
    this.hint,
    this.help,
  });

  final String label;
  final String? hint;
  final String? help;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final help = this.help;
    const muted = TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.normal,
      color: AppColors.textMuted,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Text.rich(
          TextSpan(
            text: label,
            children: [
              if (hint != null) TextSpan(text: '  $hint', style: muted),
            ],
          ),
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        child,
        if (help != null) Text(help, style: muted),
      ],
    );
  }
}
