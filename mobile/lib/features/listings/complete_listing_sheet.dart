import 'package:flutter/material.dart';

import 'listing_detail.dart';

/// Satış veya ücretsiz ilan tamamlanırken karşı tarafı sorar (FR-29).
///
/// Vazgeçilirse null döner. Karşı taraf listede yoksa `userId` boştur;
/// böylece kimse mesaj atmamışsa da ilan tamamlanabilir.
Future<({String? userId})?> showWhoGotItSheet(
  BuildContext context, {
  required String confirmLabel,
  required List<UserSummary> users,
}) {
  return showModalBottomSheet<({String? userId})>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => _WhoGotItSheet(confirmLabel: confirmLabel, users: users),
  );
}

class _WhoGotItSheet extends StatefulWidget {
  const _WhoGotItSheet({required this.confirmLabel, required this.users});

  final String confirmLabel;
  final List<UserSummary> users;

  @override
  State<_WhoGotItSheet> createState() => _WhoGotItSheetState();
}

class _WhoGotItSheetState extends State<_WhoGotItSheet> {
  static const _someoneElse = '';

  String? _selected;

  @override
  Widget build(BuildContext context) {
    final selected = _selected;
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(
                    'Who got this item?',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Text(
                    'You can rate each other afterwards. '
                    'The listing will be closed and cannot be reopened.',
                  ),
                ],
              ),
            ),
            RadioGroup<String>(
              groupValue: _selected,
              onChanged: (value) => setState(() => _selected = value),
              child: Column(
                children: [
                  for (final user in widget.users)
                    RadioListTile(value: user.id, title: Text(user.name)),
                  const RadioListTile(
                    value: _someoneElse,
                    title: Text('Someone else'),
                    subtitle: Text('You will not be able to rate each other.'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                onPressed: selected == null
                    ? null
                    : () => Navigator.pop(context, (
                        userId: selected == _someoneElse ? null : selected,
                      )),
                child: Text(widget.confirmLabel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
