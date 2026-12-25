import 'listing.dart';

/// İlan verisinin kaynağı. Ekranlar yalnızca bu arayüzü bilir; API hazır
/// olunca aynı arayüzü uygulayan bir sınıf yazılır, ekranlar değişmez.
abstract interface class ListingRepository {
  Future<List<University>> fetchUniversities();

  /// Yayındaki ilanlar: önce aciller, sonra en yeniden eskiye (FR-23, FR-35).
  /// GET /listings karşılığıdır. Boş bırakılan filtre uygulanmaz.
  Future<List<Listing>> fetchListings({
    ListingType? type,
    Set<int>? universityIds,
    bool urgentOnly = false,
  });

  /// POST / DELETE /listings/:id/favorite karşılığıdır.
  Future<void> setFavorite(String listingId, bool isFavorite);
}
