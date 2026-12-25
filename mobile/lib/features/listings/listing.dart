/// İlan türleri. [name] değerleri veritabanındaki listing_type ile aynıdır.
enum ListingType {
  sale('Sale'),
  exchange('Exchange'),
  free('Free'),
  wanted('Wanted');

  const ListingType(this.label);

  final String label;
}

class University {
  const University(this.id, this.name);

  final int id;
  final String name;
}

/// İlan kartında gösterilen bilgiler (FR-23). Detay sayfasının ek alanları
/// (açıklama, ürün durumu, ilan sahibi...) o ekran yazılırken eklenecek.
class Listing {
  const Listing({
    required this.id,
    required this.title,
    required this.type,
    required this.university,
    required this.createdAt,
    this.price,
    this.urgentUntil,
    this.isMine = false,
    this.isFavorite = false,
  });

  final String id;
  final String title;
  final ListingType type;
  final University university;
  final DateTime createdAt;

  /// Yalnızca satış ilanlarında dolu (FR-20).
  final double? price;

  /// Acil etiketinin biteceği an; acil değilse boş (FR-35).
  final DateTime? urgentUntil;

  /// Giriş yapan kullanıcının kendi ilanı mı? Kendi ilanı favorilenemez (FR-26).
  final bool isMine;
  final bool isFavorite;

  bool get isUrgent => urgentUntil?.isAfter(DateTime.now()) ?? false;

  /// "150 TL" veya "149.50 TL"; satış ilanı değilse null.
  String? get priceLabel {
    final price = this.price;
    if (price == null) return null;
    final isWhole = price == price.roundToDouble();
    return '${price.toStringAsFixed(isWhole ? 0 : 2)} TL';
  }

  Listing withFavorite(bool isFavorite) => Listing(
    id: id,
    title: title,
    type: type,
    university: university,
    createdAt: createdAt,
    price: price,
    urgentUntil: urgentUntil,
    isMine: isMine,
    isFavorite: isFavorite,
  );
}
