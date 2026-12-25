import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/notification_bell.dart';
import '../listings/listing.dart';
import '../listings/listing_card.dart';
import '../listings/listing_repository.dart';
import 'university_filter.dart';

/// Ana sayfa (Şekil 5.1): ilan listesi ve hızlı filtreler
/// (FR-23, FR-26, FR-34, FR-35).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.repository});

  final ListingRepository repository;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<University> _universities = const [];
  List<Listing> _listings = const [];
  bool _isLoading = true;
  bool _hasError = false;

  ListingType? _type;
  bool _urgentOnly = false;

  /// null: tüm üniversiteler.
  Set<int>? _universityIds;

  /// Filtreler hızlı değişince eski isteğin geç gelen cevabını atmak için.
  int _lastRequest = 0;

  bool get _hasFilters =>
      _type != null || _urgentOnly || _universityIds != null;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    final saved = await UniversityFilterStore.load();
    if (!mounted) return;
    _universityIds = saved;
    await _load();
  }

  Future<void> _load() async {
    final request = ++_lastRequest;
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    try {
      final universities = _universities.isEmpty
          ? await widget.repository.fetchUniversities()
          : _universities;
      final listings = await widget.repository.fetchListings(
        type: _type,
        universityIds: _universityIds,
        urgentOnly: _urgentOnly,
      );
      if (!mounted || request != _lastRequest) return;
      setState(() {
        _universities = universities;
        _listings = listings;
        _isLoading = false;
      });
    } on Exception {
      if (!mounted || request != _lastRequest) return;
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  Future<void> _pickUniversities() async {
    final allIds = {for (final u in _universities) u.id};
    final picked = await showUniversityFilter(
      context,
      universities: _universities,
      selected: _universityIds ?? allIds,
    );
    if (picked == null || !mounted) return;
    // Hepsi seçiliyse null saklanır; sonradan eklenen üniversite de görünür.
    _universityIds = picked.length == allIds.length ? null : picked;
    await Future.wait([UniversityFilterStore.save(_universityIds), _load()]);
  }

  Future<void> _clearFilters() async {
    _type = null;
    _urgentOnly = false;
    _universityIds = null;
    await Future.wait([UniversityFilterStore.save(null), _load()]);
  }

  /// Kalbi hemen değiştirir; kayıt başarısız olursa geri alır.
  Future<void> _toggleFavorite(Listing listing) async {
    final isFavorite = !listing.isFavorite;
    _showFavorite(listing.id, isFavorite);
    try {
      await widget.repository.setFavorite(listing.id, isFavorite);
    } on Exception {
      if (!mounted) return;
      _showFavorite(listing.id, !isFavorite);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Could not update favorites. Check your connection and try again.',
          ),
        ),
      );
    }
  }

  void _showFavorite(String id, bool isFavorite) {
    setState(() {
      _listings = [
        for (final l in _listings)
          if (l.id == id) l.withFavorite(isFavorite) else l,
      ];
    });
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
          Expanded(child: _buildContent()),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    final selectedCount = _universityIds?.length ?? _universities.length;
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
                  _universities.isEmpty
                      ? 'Universities'
                      : 'Universities ($selectedCount)',
                ),
                const Icon(Icons.arrow_drop_down, size: 18),
              ],
            ),
            onPressed: _universities.isEmpty ? null : _pickUniversities,
          ),
          FilterChip(
            label: const Text('Urgent only'),
            showCheckmark: false,
            selected: _urgentOnly,
            onSelected: (selected) {
              _urgentOnly = selected;
              _load();
            },
          ),
          for (final type in [null, ...ListingType.values])
            ChoiceChip(
              label: Text(type?.label ?? 'All'),
              showCheckmark: false,
              selected: _type == type,
              onSelected: (_) {
                _type = type;
                _load();
              },
            ),
        ],
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading && _listings.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_hasError) {
      return _Message(
        text: 'Could not load listings. Check your connection and try again.',
        buttonLabel: 'Try again',
        onPressed: _load,
      );
    }
    if (_listings.isEmpty) {
      return _hasFilters
          ? _Message(
              text: 'No listings match your filters.',
              buttonLabel: 'Clear filters',
              onPressed: _clearFilters,
            )
          : _Message(
              text: 'No listings yet. Be the first to add one!',
              buttonLabel: 'Create listing',
              onPressed: () => context.push(AppRoutes.createListing),
            );
    }
    return RefreshIndicator(
      onRefresh: _load,
      // Izgara yerine ikişerli satırlar: kart yüksekliği içeriğe göre değişir,
      // büyük yazı boyutunda metin taşmaz.
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        itemCount: (_listings.length / 2).ceil(),
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (_, row) => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Expanded(child: _buildCard(row * 2)),
            Expanded(
              child: row * 2 + 1 < _listings.length
                  ? _buildCard(row * 2 + 1)
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(int index) {
    final listing = _listings[index];
    return ListingCard(
      listing: listing,
      onTap: () => context.push(AppRoutes.listing(listing.id)),
      onFavorite: () => _toggleFavorite(listing),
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

class _Message extends StatelessWidget {
  const _Message({
    required this.text,
    required this.buttonLabel,
    required this.onPressed,
  });

  final String text;
  final String buttonLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          spacing: 16,
          children: [
            Text(text, textAlign: TextAlign.center),
            OutlinedButton(onPressed: onPressed, child: Text(buttonLabel)),
          ],
        ),
      ),
    );
  }
}
