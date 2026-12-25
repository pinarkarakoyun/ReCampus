import 'package:flutter/foundation.dart' show Listenable;

import 'listing.dart';
import 'listing_detail.dart';
import 'listing_draft.dart';

/// İlan silinmiş, kaldırılmış ya da hiç yok.
class ListingNotFoundException implements Exception {
  const ListingNotFoundException();
}

/// İlan verisinin kaynağı. Ekranlar yalnızca bu arayüzü bilir; API hazır
/// olunca aynı arayüzü uygulayan bir sınıf yazılır, ekranlar değişmez.
abstract interface class ListingRepository {
  /// Bir ilan eklenince, değişince, silinince ya da favorilenince haber verir.
  /// Açık listeler bunu dinleyip kendini yeniler.
  Listenable get changes;

  Future<List<University>> fetchUniversities();

  /// GET /categories. Yönetici değiştirebildiği için sabit yazılmaz (FR-33).
  Future<List<Category>> fetchCategories();

  /// Sistemde tanımlı fakülte ve bölümler (FR-25).
  Future<List<Faculty>> fetchFaculties();

  /// GET /categories/suggest?title=. Uygun kategori yoksa null (FR-52).
  Future<Category?> suggestCategory(String title);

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

  /// POST /listings. Yeni ilanın id'sini döner.
  Future<String> createListing(ListingDraft draft);

  /// PATCH /listings/:id
  Future<void> updateListing(String id, ListingDraft draft);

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
