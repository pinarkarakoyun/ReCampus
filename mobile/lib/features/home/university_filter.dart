import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../listings/listing.dart';

/// Üniversite seçimini telefonda saklar; uygulama yeniden açılınca hatırlanır
/// (FR-34).
abstract final class UniversityFilterStore {
  static const _key = 'selected_university_ids';
  static final _saveCount = ValueNotifier(0);

  /// Seçim kaydedilince haber verir; ana sayfa ve arama aynı seçimi gösterir.
  static Listenable get changes => _saveCount;

  /// Hiç seçim yapılmadıysa null döner; bu "tüm üniversiteler" demektir.
  static Future<Set<int>?> load() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key)?.map(int.parse).toSet();
  }

  static Future<void> save(Set<int>? ids) async {
    final prefs = await SharedPreferences.getInstance();
    if (ids == null) {
      await prefs.remove(_key);
    } else {
      await prefs.setStringList(_key, [for (final id in ids) '$id']);
    }
    _saveCount.value++;
  }
}

/// Üniversite seçim penceresini açar. Vazgeçilirse null döner.
Future<Set<int>?> showUniversityFilter(
  BuildContext context, {
  required List<University> universities,
  required Set<int> selected,
}) {
  return showModalBottomSheet<Set<int>>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    useSafeArea: true,
    useRootNavigator: true,
    builder: (_) =>
        _UniversitySheet(universities: universities, initial: selected),
  );
}

class _UniversitySheet extends StatefulWidget {
  const _UniversitySheet({required this.universities, required this.initial});

  final List<University> universities;
  final Set<int> initial;

  @override
  State<_UniversitySheet> createState() => _UniversitySheetState();
}

class _UniversitySheetState extends State<_UniversitySheet> {
  late final _selected = {...widget.initial};

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Universities',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            for (final university in widget.universities)
              CheckboxListTile(
                title: Text(university.name),
                value: _selected.contains(university.id),
                onChanged: (checked) => setState(() {
                  if (checked!) {
                    _selected.add(university.id);
                  } else {
                    _selected.remove(university.id);
                  }
                }),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                // En az bir üniversite seçilmeli; yoksa liste hep boş kalır.
                onPressed: _selected.isEmpty
                    ? null
                    : () => Navigator.pop(context, _selected),
                child: Text(
                  _selected.isEmpty ? 'Select at least one' : 'Show listings',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
