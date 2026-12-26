import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/widgets/message_view.dart';
import '../home/university_filter.dart';
import 'favorite_button.dart';
import 'listing.dart';
import 'listing_card.dart';
import 'listing_filters.dart';
import 'listing_repository.dart';

/// Filtreli ilan listesi gösteren ekranların ortak kısmı: yükleme, yenileme,
/// favori ve boş/hata durumları. Ana sayfa ve arama kullanır.
mixin ListingResults<T extends StatefulWidget> on State<T> {
  ListingRepository get repository;

  ListingFilters filters = const ListingFilters();

  /// Ekrandaki listenin ait olduğu filtreler. Yeni sonuç gelene kadar
  /// [filters]'tan farklı olabilir.
  ListingFilters shownFilters = const ListingFilters();
  List<Listing> listings = const [];
  List<University> universities = const [];
  bool isLoading = true;
  bool hasError = false;

  /// Filtreler hızlı değişince eski isteğin geç gelen cevabını atmak için.
  int _lastRequest = 0;

  /// Kaydı süren kalp sayısı. Kendi değişikliğimiz için liste yenilenmez.
  int _pendingFavorites = 0;

  @override
  void initState() {
    super.initState();
    repository.changes.addListener(_onListingsChanged);
    UniversityFilterStore.changes.addListener(_onUniversitiesSaved);
    _start();
  }

  @override
  void dispose() {
    repository.changes.removeListener(_onListingsChanged);
    UniversityFilterStore.changes.removeListener(_onUniversitiesSaved);
    super.dispose();
  }

  /// Başka bir ekranda ilan eklendi, değişti, silindi ya da favorilendi.
  void _onListingsChanged() {
    if (_pendingFavorites == 0) loadListings();
  }

  /// Üniversite seçimi ortaktır: biri değiştirince diğer sekme de uyar (FR-34).
  Future<void> _onUniversitiesSaved() async {
    final saved = await UniversityFilterStore.load();
    if (!mounted || setEquals(saved, filters.universityIds)) return;
    filters = filters.copyWith(universityIds: () => saved);
    await loadListings();
  }

  Future<void> _start() async {
    final saved = await UniversityFilterStore.load();
    if (!mounted) return;
    filters = filters.copyWith(universityIds: () => saved);
    await loadListings();
  }

  Future<void> loadListings() async {
    final request = ++_lastRequest;
    final requested = filters;
    setState(() {
      isLoading = true;
      hasError = false;
    });
    try {
      final allUniversities = universities.isEmpty
          ? await repository.fetchUniversities()
          : universities;
      final result = await repository.fetchListings(requested);
      if (!mounted || request != _lastRequest) return;
      setState(() {
        universities = allUniversities;
        listings = result;
        shownFilters = requested;
        isLoading = false;
      });
    } on Exception {
      if (!mounted || request != _lastRequest) return;
      setState(() {
        hasError = true;
        isLoading = false;
      });
    }
  }

  Future<void> updateFilters(ListingFilters value) async {
    final isUniversityChanged = !setEquals(
      value.universityIds,
      filters.universityIds,
    );
    filters = value;
    await Future.wait([
      if (isUniversityChanged) UniversityFilterStore.save(value.universityIds),
      loadListings(),
    ]);
  }

  /// Arama kelimesi dahil her şeyi temizler; tüm ilanlara dönülür (FR-24).
  Future<void> clearFilters() => updateFilters(const ListingFilters());

  Future<void> _toggleFavorite(Listing listing) async {
    _pendingFavorites++;
    await toggleFavorite(
      context,
      repository: repository,
      listing: listing,
      show: (isFavorite) => _showFavorite(listing.id, isFavorite),
    );
    _pendingFavorites--;
  }

  void _showFavorite(String id, bool isFavorite) {
    setState(() {
      listings = [
        for (final l in listings)
          if (l.id == id) l.copyWith(isFavorite: isFavorite) else l,
      ];
    });
  }

  Widget buildResults({required String noMatchText}) {
    if (isLoading && listings.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (hasError) {
      return MessageView(
        text: 'Could not load listings. Check your connection and try again.',
        buttonLabel: 'Try again',
        onPressed: loadListings,
      );
    }
    if (listings.isEmpty) {
      return shownFilters.isEmpty
          ? MessageView(
              text: 'No listings yet. Be the first to add one!',
              buttonLabel: 'Create listing',
              onPressed: () => context.push(AppRoutes.createListing),
            )
          : MessageView(
              text: noMatchText,
              buttonLabel: 'Clear filters',
              onPressed: clearFilters,
            );
    }
    return RefreshIndicator(
      onRefresh: loadListings,
      // Izgara yerine ikişerli satırlar: kart yüksekliği içeriğe göre değişir,
      // büyük yazı boyutunda metin taşmaz.
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        itemCount: (listings.length / 2).ceil(),
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (_, row) => Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Expanded(child: _buildCard(row * 2)),
            Expanded(
              child: row * 2 + 1 < listings.length
                  ? _buildCard(row * 2 + 1)
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(int index) {
    final listing = listings[index];
    return ListingCard(
      listing: listing,
      onTap: () => context.push(AppRoutes.listing(listing.id)),
      onFavorite: () => _toggleFavorite(listing),
    );
  }
}
