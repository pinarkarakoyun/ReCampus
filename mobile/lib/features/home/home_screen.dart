import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/notification_bell.dart';
import '../listings/listing.dart';
import '../listings/listing_repository.dart';
import '../listings/listing_results.dart';
import 'university_filter.dart';

/// Ana sayfa (Şekil 5.1): ilan listesi ve hızlı filtreler
/// (FR-23, FR-26, FR-34, FR-35).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.repository});

  final ListingRepository repository;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with ListingResults {
  @override
  ListingRepository get repository => widget.repository;

  Future<void> _pickUniversities() async {
    final allIds = {for (final u in universities) u.id};
    final picked = await showUniversityFilter(
      context,
      universities: universities,
      selected: filters.universityIds ?? allIds,
    );
    if (picked == null || !mounted) return;
    // Hepsi seçiliyse null saklanır; sonradan eklenen üniversite de görünür.
    await updateFilters(
      filters.copyWith(
        universityIds: () => picked.length == allIds.length ? null : picked,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RECAMPUS'),
        actions: const [NotificationBell()],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: _SearchBox(),
          ),
          _buildFilters(),
          Expanded(
            child: buildResults(noMatchText: 'No listings match your filters.'),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    final selectedCount = filters.universityIds?.length ?? universities.length;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        spacing: 8,
        children: [
          ActionChip(
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  universities.isEmpty
                      ? 'Universities'
                      : 'Universities ($selectedCount)',
                ),
                const Icon(Icons.arrow_drop_down, size: 18),
              ],
            ),
            onPressed: universities.isEmpty ? null : _pickUniversities,
          ),
          FilterChip(
            label: const Text('Urgent only'),
            showCheckmark: false,
            selected: filters.urgentOnly,
            onSelected: (selected) =>
                updateFilters(filters.copyWith(urgentOnly: selected)),
          ),
          for (final type in [null, ...ListingType.values])
            ChoiceChip(
              label: Text(type?.label ?? 'All'),
              showCheckmark: false,
              selected: filters.type == type,
              onSelected: (_) =>
                  updateFilters(filters.copyWith(type: () => type)),
            ),
        ],
      ),
    );
  }
}

/// Arama kutusu görünümünde kısayol: arama Search sekmesinde yapılır.
class _SearchBox extends StatelessWidget {
  const _SearchBox();

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.fieldBackground,
      borderRadius: BorderRadius.circular(8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go(AppRoutes.search),
        child: Row(
          children: [
            const Padding(
              padding: EdgeInsets.all(12),
              child: Icon(Icons.search, color: AppColors.textMuted),
            ),
            const Expanded(
              child: Text(
                'Search listings or course name',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: AppColors.textMuted),
              ),
            ),
            IconButton(
              tooltip: 'Search by photo',
              onPressed: () => context.go(AppRoutes.photoSearch),
              icon: const Icon(Icons.photo_camera_outlined),
            ),
          ],
        ),
      ),
    );
  }
}
