import 'listing.dart';
import 'listing_detail.dart';

/// İlan silinmiş, kaldırılmış ya da hiç yok.
class ListingNotFoundException implements Exception {
  const ListingNotFoundException();
}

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

  /// GET /listings/:id. İlan yoksa [ListingNotFoundException] atar.
  Future<ListingDetail> fetchListing(String id);

  /// GET /listings/:id/similar. En çok 5 ilan (FR-50).
  Future<List<Listing>> fetchSimilar(String id);

  /// POST / DELETE /listings/:id/favorite karşılığıdır.
  Future<void> setFavorite(String listingId, bool isFavorite);

  /// DELETE /listings/:id
  Future<void> deleteListing(String id);

  /// İlan hakkında ilan sahibine mesaj atmış kullanıcılar (FR-29).
  Future<List<UserSummary>> fetchInterestedUsers(String listingId);

  /// PATCH /listings/:id/status. Yeni durum ilan türünden bellidir.
  /// [completedWithUserId] yalnızca satış ve ücretsiz ilanda, karşı taraf
  /// listeden seçildiyse doludur.
  Future<void> completeListing(String id, {String? completedWithUserId});
}
