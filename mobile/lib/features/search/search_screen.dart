import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/notification_bell.dart';
import '../listings/listing_filters.dart';
import '../listings/listing_repository.dart';
import '../listings/listing_results.dart';

/// Arama (Şekil 5.3): kelimeyle arama ve uygulanan filtreler
/// (FR-24, FR-25, FR-34, FR-35).
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, required this.repository});

  final ListingRepository repository;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> with ListingResults {
  /// Her harfte istek atmamak için yazma durunca aranır.
  static const _typingPause = Duration(milliseconds: 400);

  final _query = TextEditingController();
  Timer? _typing;

  @override
  ListingRepository get repository => widget.repository;

  @override
  void dispose() {
    _typing?.cancel();
    _query.dispose();
    super.dispose();
  }

  void _onQueryChanged(String _) {
    _typing?.cancel();
    _typing = Timer(_typingPause, _search);
  }

  void _search() {
    _typing?.cancel();
    final query = _query.text.trim();
    if (query != filters.query) updateFilters(filters.copyWith(query: query));
  }

  void _clearQuery() {
    _query.clear();
    _search();
  }

  @override
  Future<void> clearFilters() {
    _typing?.cancel();
    _query.clear();
    return super.clearFilters();
  }

  Future<void> _openFilters() async {
    FocusScope.of(context).unfocus();
    _search();
    final picked = await context.push<ListingFilters>(
      AppRoutes.filters,
      extra: filters,
    );
    if (picked != null && mounted) await updateFilters(picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        actions: const [NotificationBell()],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: _buildSearchField(),
          ),
          _buildFilterChips(),
          if (!hasError && listings.isNotEmpty) _buildSummary(),
          Expanded(
            child: buildResults(
              noMatchText:
                  'No results found. Try another word or clear the filters.',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _query,
      textInputAction: TextInputAction.search,
      autocorrect: false,
      maxLength: 100,
      onChanged: _onQueryChanged,
      onSubmitted: (_) => _search(),
      decoration: InputDecoration(
        hintText: 'Search listings or course name',
        counterText: '',
        filled: true,
        fillColor: AppColors.fieldBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        prefixIcon: const Icon(Icons.search, color: AppColors.textMuted),
        suffixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListenableBuilder(
              listenable: _query,
              builder: (_, _) => _query.text.isEmpty
                  ? const SizedBox.shrink()
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: _clearQuery,
                      icon: const Icon(Icons.close),
                    ),
            ),
            IconButton(
              tooltip: 'Search by photo',
              onPressed: () => context.push(AppRoutes.photoSearch),
              icon: const Icon(Icons.photo_camera_outlined),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChips() {
    final count = filters.count;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        spacing: 8,
        children: [
          ActionChip(
            avatar: const Icon(Icons.tune, size: 18, color: Colors.white),
            label: Text(count == 0 ? 'Filters' : 'Filters ($count)'),
            labelStyle: const TextStyle(color: Colors.white),
            backgroundColor: Colors.black87,
            side: BorderSide.none,
            onPressed: _openFilters,
          ),
          for (final (label, without) in _activeFilters())
            ActionChip(
              tooltip: 'Remove filter: $label',
              label: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 4,
                children: [Text(label), const Icon(Icons.close, size: 16)],
              ),
              backgroundColor: AppColors.primaryLight,
              onPressed: () => updateFilters(without),
            ),
        ],
      ),
    );
  }

  /// Etkin her filtrenin yazısı ve o filtre kaldırılınca geriye kalanlar.
  List<(String, ListingFilters)> _activeFilters() {
    final ListingFilters(
      :type,
      :category,
      :condition,
      :universityIds,
      :faculty,
      :department,
    ) = filters;
    return [
      if (category != null)
        (category.name, filters.copyWith(category: () => null)),
      if (universityIds != null)
        (
          _universityLabel(universityIds),
          filters.copyWith(universityIds: () => null),
        ),
      if (type != null) (type.label, filters.copyWith(type: () => null)),
      if (condition != null)
        (condition, filters.copyWith(condition: () => null)),
      if (filters.hasPrice)
        (
          filters.priceLabel,
          filters.copyWith(minPrice: () => null, maxPrice: () => null),
        ),
      if (faculty != null)
        (
          department ?? faculty,
          filters.copyWith(faculty: () => null, department: () => null),
        ),
      if (filters.urgentOnly)
        ('Urgent only', filters.copyWith(urgentOnly: false)),
    ];
  }

  String _universityLabel(Set<int> ids) {
    if (ids.length > 1) return '${ids.length} universities';
    return universities
            .where((u) => ids.contains(u.id))
            .map((u) => u.name)
            .firstOrNull ??
        '1 university';
  }

  Widget _buildSummary() {
    final count = listings.length;
    final query = shownFilters.query;
    final noun = shownFilters.isEmpty ? 'listing' : 'result';
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      // Büyük yazıda yan yana sığmazsa düğme alt satıra iner.
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              '$count $noun${count == 1 ? '' : 's'}'
              '${query.isEmpty ? '' : ' for "$query"'}',
              style: const TextStyle(color: AppColors.textMuted),
            ),
            if (!filters.isEmpty)
              TextButton(
                onPressed: clearFilters,
                child: const Text('Clear filters'),
              ),
          ],
        ),
      ),
    );
  }
}
