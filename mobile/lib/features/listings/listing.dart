import 'dart:typed_data';

/// İlan durumları (FR-29). Silinen ve kaldırılan ilanlar uygulamaya hiç gelmez.
enum ListingStatus {
  active('Active'),
  sold('Sold'),
  exchanged('Exchanged'),
  given('Given'),
  found('Found');

  const ListingStatus(this.label);

  final String label;
}

/// İlan türleri. [name] değerleri veritabanındaki listing_type ile aynıdır.
enum ListingType {
  sale('Sale', ListingStatus.sold),
  exchange('Exchange', ListingStatus.exchanged),
  free('Free', ListingStatus.given),
  wanted('Wanted', ListingStatus.found);

  const ListingType(this.label, this.completedStatus);

  final String label;

  /// Bu türdeki ilan tamamlanınca alacağı durum (FR-29).
  final ListingStatus completedStatus;

  /// Tamamlarken karşı taraf seçilir mi? Takasta karşı taraf kabul edilen
  /// tekliften bellidir, "aranıyor" ilanında ise karşı taraf yoktur.
  bool get asksWhoGotIt => this == sale || this == free;
}

class University {
  const University(this.id, this.name);

  final int id;
  final String name;
}

class Category {
  const Category(this.id, this.name);

  final int id;
  final String name;
}

/// İlan fotoğrafı. API bağlanınca buraya fotoğrafın adresi de eklenecek.
class ListingPhoto {
  const ListingPhoto([this.bytes]);

  /// Örnek ilanlarda boştur; yerine gri kutu gösterilir.
  final Uint8List? bytes;
}

/// İlan kartında gösterilen bilgiler (FR-23).
class Listing {
  const Listing({
    required this.id,
    required this.title,
    required this.type,
    required this.university,
    required this.createdAt,
    this.status = ListingStatus.active,
    this.cover,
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
  final ListingStatus status;

  /// İlk fotoğraf (FR-21); "aranıyor" ilanında olmayabilir.
  final ListingPhoto? cover;

  /// Yalnızca satış ilanlarında dolu (FR-20).
  final double? price;

  /// Acil etiketinin biteceği an; acil değilse boş (FR-35).
  final DateTime? urgentUntil;

  /// Giriş yapan kullanıcının kendi ilanı mı? Kendi ilanı favorilenemez (FR-26).
  final bool isMine;
  final bool isFavorite;

  bool get isActive => status == ListingStatus.active;

  bool get isUrgent =>
      isActive && (urgentUntil?.isAfter(DateTime.now()) ?? false);

  /// "150 TL" veya "149.50 TL"; satış ilanı değilse null.
  String? get priceLabel {
    final price = this.price;
    if (price == null) return null;
    final isWhole = price == price.roundToDouble();
    return '${price.toStringAsFixed(isWhole ? 0 : 2)} TL';
  }

  Listing copyWith({ListingStatus? status, bool? isFavorite}) => Listing(
    id: id,
    title: title,
    type: type,
    university: university,
    createdAt: createdAt,
    status: status ?? this.status,
    cover: cover,
    price: price,
    urgentUntil: urgentUntil,
    isMine: isMine,
    isFavorite: isFavorite ?? this.isFavorite,
  );
}
