import 'listing.dart';
import 'price.dart';

/// Ana sayfa ve aramada kullanılan filtreler (FR-24, FR-25, FR-34, FR-35).
/// Hepsi birlikte uygulanır; boş bırakılan uygulanmaz.
class ListingFilters {
  const ListingFilters({
    this.query = '',
    this.type,
    this.category,
    this.condition,
    this.minPrice,
    this.maxPrice,
    this.universityIds,
    this.faculty,
    this.department,
    this.urgentOnly = false,
  });

  /// Başlık, açıklama ve ders isminde aranan kelime.
  final String query;
  final ListingType? type;
  final Category? category;
  final String? condition;

  /// Fiyat aralığı yalnızca satış ilanlarını eler; fiyatı olmayan takas,
  /// ücretsiz ve aranıyor ilanları sonuçta kalır (FR-24, SR-01).
  final double? minPrice;
  final double? maxPrice;

  /// null: tüm üniversiteler.
  final Set<int>? universityIds;
  final String? faculty;
  final String? department;
  final bool urgentOnly;

  bool get hasPrice => minPrice != null || maxPrice != null;

  /// Arama kelimesi dışındaki etkin filtre sayısı. Fakülte ve bölüm tek sayılır.
  int get count => [
    type != null,
    category != null,
    condition != null,
    hasPrice,
    universityIds != null,
    faculty != null,
    urgentOnly,
  ].where((isActive) => isActive).length;

  bool get isEmpty => query.isEmpty && count == 0;

  String get priceLabel => switch ((minPrice, maxPrice)) {
    (final min?, final max?) => '${formatPrice(min)} – ${formatPrice(max)}',
    (final min?, null) => 'From ${formatPrice(min)}',
    (null, final max?) => 'Up to ${formatPrice(max)}',
    _ => '',
  };

  /// Boş olabilen alanlar fonksiyonla verilir; böylece "değiştirme" ile
  /// "null yap" ayırt edilir: `copyWith(type: () => null)`.
  ListingFilters copyWith({
    String? query,
    ListingType? Function()? type,
    Category? Function()? category,
    String? Function()? condition,
    double? Function()? minPrice,
    double? Function()? maxPrice,
    Set<int>? Function()? universityIds,
    String? Function()? faculty,
    String? Function()? department,
    bool? urgentOnly,
  }) => ListingFilters(
    query: query ?? this.query,
    type: type == null ? this.type : type(),
    category: category == null ? this.category : category(),
    condition: condition == null ? this.condition : condition(),
    minPrice: minPrice == null ? this.minPrice : minPrice(),
    maxPrice: maxPrice == null ? this.maxPrice : maxPrice(),
    universityIds: universityIds == null ? this.universityIds : universityIds(),
    faculty: faculty == null ? this.faculty : faculty(),
    department: department == null ? this.department : department(),
    urgentOnly: urgentOnly ?? this.urgentOnly,
  );
}
