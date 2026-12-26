import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/form_section.dart';
import '../../core/widgets/message_view.dart';
import '../listings/listing.dart';
import '../listings/listing_draft.dart';
import '../listings/listing_filters.dart';
import '../listings/listing_repository.dart';
import '../listings/price.dart';

/// Filtre ekranı (Şekil 5.3; FR-24, FR-25, FR-34, FR-35). Seçilen filtreleri
/// geri döndürür; geri tuşuyla çıkılırsa hiçbir şey değişmez.
class FiltersScreen extends StatefulWidget {
  const FiltersScreen({
    super.key,
    required this.repository,
    this.initial = const ListingFilters(),
  });

  final ListingRepository repository;
  final ListingFilters initial;

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  late ListingFilters _filters = widget.initial;
  late final _minPrice = TextEditingController(
    text: _priceText(widget.initial.minPrice),
  );
  late final _maxPrice = TextEditingController(
    text: _priceText(widget.initial.maxPrice),
  );

  List<University> _universities = const [];
  List<Category> _categories = const [];
  List<Faculty> _faculties = const [];
  bool _isLoading = true;
  bool _hasError = false;

  /// Butondaki sonuç sayısı; bilinmiyorsa null.
  int? _resultCount;
  int _lastCount = 0;
  Timer? _countDelay;

  /// Temizleyince artar; açılır listeler sıfırdan oluşturulur.
  int _resets = 0;

  bool get _isPriceValid {
    final ListingFilters(:minPrice, :maxPrice) = _filters;
    return minPrice == null || maxPrice == null || minPrice <= maxPrice;
  }

  static String _priceText(double? price) =>
      price == null ? '' : formatPrice(price).replaceAll(' TL', '');

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _countDelay?.cancel();
    _minPrice.dispose();
    _maxPrice.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    try {
      final (universities, categories, faculties) = await (
        widget.repository.fetchUniversities(),
        widget.repository.fetchCategories(),
        widget.repository.fetchFaculties(),
      ).wait;
      if (!mounted) return;
      setState(() {
        _universities = universities;
        _categories = categories;
        _faculties = faculties;
        _isLoading = false;
      });
      await _countResults();
    } on ParallelWaitError {
      if (!mounted) return;
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  void _change(ListingFilters filters) {
    setState(() {
      _filters = filters;
      _resultCount = null;
    });
    // Yoldaki eski sayım, yeni filtrelerin sayısı sanılmasın.
    _lastCount++;
    // Fiyat yazarken her rakamda istek atılmasın.
    _countDelay?.cancel();
    _countDelay = Timer(const Duration(milliseconds: 300), _countResults);
  }

  Future<void> _countResults() async {
    final request = ++_lastCount;
    if (!_isPriceValid) return;
    int? count;
    try {
      count = (await widget.repository.fetchListings(_filters)).length;
    } on Exception {
      // Sayı yalnızca bilgi; alınamazsa buton sayısız çalışır.
    }
    if (mounted && request == _lastCount) setState(() => _resultCount = count);
  }

  void _clear() {
    _minPrice.clear();
    _maxPrice.clear();
    _resets++;
    // Arama kelimesi bu ekranda görünmediği için korunur.
    _change(ListingFilters(query: _filters.query));
  }

  void _toggleUniversity(int id) {
    final ids = {...?_filters.universityIds};
    if (!ids.remove(id)) ids.add(id);
    // Hiçbiri ya da hepsi seçiliyse filtre yok demektir.
    final isAll = ids.isEmpty || ids.length == _universities.length;
    _change(_filters.copyWith(universityIds: () => isAll ? null : ids));
  }

  void _selectType(ListingType? type) {
    final hasPrice = type == null || type == ListingType.sale;
    if (!hasPrice) {
      _minPrice.clear();
      _maxPrice.clear();
    }
    _change(
      _filters.copyWith(
        type: () => type,
        minPrice: hasPrice ? null : () => null,
        maxPrice: hasPrice ? null : () => null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isReady = !_isLoading && !_hasError;
    return Scaffold(
      appBar: AppBar(title: const Text('Filters')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _hasError
          ? MessageView(
              text:
                  'Could not load the filters. '
                  'Check your connection and try again.',
              buttonLabel: 'Try again',
              onPressed: _load,
            )
          : _buildBody(),
      bottomNavigationBar: isReady ? _buildButtons() : null,
    );
  }

  Widget _buildButtons() {
    final count = _resultCount;
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            spacing: 12,
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _clear,
                  child: const Text(
                    'Clear filters',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              Expanded(
                child: FilledButton(
                  onPressed: _isPriceValid ? () => context.pop(_filters) : null,
                  child: Text(
                    count == null
                        ? 'Show results'
                        : 'Show $count result${count == 1 ? '' : 's'}',
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    final type = _filters.type;
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.all(16),
      child: Column(
        key: ValueKey(_resets),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 20,
        children: [
          FormSection(
            label: 'Universities',
            hint: 'Select one or more',
            help: 'Your selection is remembered next time you open the app.',
            child: Wrap(
              spacing: 8,
              children: [
                for (final university in _universities)
                  FilterChip(
                    label: Text(university.name),
                    selected:
                        _filters.universityIds?.contains(university.id) ??
                        false,
                    onSelected: (_) => _toggleUniversity(university.id),
                  ),
              ],
            ),
          ),
          FormSection(
            label: 'Listing type',
            child: _buildChoices(
              ListingType.values,
              selected: type,
              label: (type) => type.label,
              onChanged: _selectType,
            ),
          ),
          FormSection(
            label: 'Category',
            child: _buildDropdown<int>(
              key: const Key('category'),
              value: _filters.category?.id,
              anyLabel: 'Any category',
              items: {for (final c in _categories) c.id: c.name},
              onChanged: (id) => _change(
                _filters.copyWith(
                  category: () =>
                      _categories.where((c) => c.id == id).firstOrNull,
                ),
              ),
            ),
          ),
          FormSection(
            label: 'Condition',
            child: _buildChoices(
              listingConditions,
              selected: _filters.condition,
              label: (condition) => condition,
              onChanged: (condition) =>
                  _change(_filters.copyWith(condition: () => condition)),
            ),
          ),
          if (type == null || type == ListingType.sale)
            FormSection(
              label: 'Price range',
              hint: 'Sale listings only',
              child: _buildPriceRange(),
            ),
          FormSection(
            label: 'Academic field',
            hint: 'Optional',
            child: _buildAcademicField(),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text(
              'Urgent listings only',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            value: _filters.urgentOnly,
            onChanged: (value) => _change(_filters.copyWith(urgentOnly: value)),
          ),
        ],
      ),
    );
  }

  /// Tek seçimlik çipler; seçili olana yeniden dokunmak seçimi kaldırır.
  Widget _buildChoices<V>(
    List<V> values, {
    required V? selected,
    required String Function(V) label,
    required void Function(V?) onChanged,
  }) {
    return Wrap(
      spacing: 8,
      children: [
        for (final value in values)
          ChoiceChip(
            label: Text(label(value)),
            selected: value == selected,
            onSelected: (isSelected) => onChanged(isSelected ? value : null),
          ),
      ],
    );
  }

  Widget _buildDropdown<V>({
    required Key key,
    required V? value,
    required String anyLabel,
    required Map<V, String> items,
    required void Function(V?) onChanged,
  }) {
    return DropdownButtonFormField<V?>(
      key: key,
      // Seçili kategori bu arada silinmişse liste hata vermesin.
      initialValue: items.containsKey(value) ? value : null,
      isExpanded: true,
      items: [
        DropdownMenuItem(child: Text(anyLabel)),
        for (final MapEntry(:key, :value) in items.entries)
          DropdownMenuItem(
            value: key,
            child: Text(value, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: onChanged,
    );
  }

  Widget _buildPriceRange() {
    Widget field(
      String hint,
      TextEditingController controller,
      ListingFilters Function(double?) withPrice,
    ) => Expanded(
      child: TextField(
        key: Key(hint),
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [priceInputFormatter],
        decoration: InputDecoration(hintText: hint, suffixText: 'TL'),
        onChanged: (text) => _change(withPrice(parsePrice(text))),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Row(
          spacing: 12,
          children: [
            field(
              'Min',
              _minPrice,
              (price) => _filters.copyWith(minPrice: () => price),
            ),
            const Text('–'),
            field(
              'Max',
              _maxPrice,
              (price) => _filters.copyWith(maxPrice: () => price),
            ),
          ],
        ),
        if (!_isPriceValid)
          const Text(
            'Min is higher than max. Lower min or raise max.',
            style: TextStyle(fontSize: 12, color: AppColors.urgent),
          ),
      ],
    );
  }

  Widget _buildAcademicField() {
    final faculty = _faculties
        .where((f) => f.name == _filters.faculty)
        .firstOrNull;
    return Column(
      spacing: 8,
      children: [
        _buildDropdown<String>(
          key: const Key('faculty'),
          value: faculty?.name,
          anyLabel: 'Any faculty',
          items: {for (final f in _faculties) f.name: f.name},
          onChanged: (name) => _change(
            _filters.copyWith(faculty: () => name, department: () => null),
          ),
        ),
        if (faculty != null)
          _buildDropdown<String>(
            // Fakülte değişince alan sıfırdan oluşturulsun.
            key: ValueKey('department of ${faculty.name}'),
            value: _filters.department,
            anyLabel: 'Any department',
            items: {for (final d in faculty.departments) d: d},
            onChanged: (name) =>
                _change(_filters.copyWith(department: () => name)),
          ),
      ],
    );
  }
}
