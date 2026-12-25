import 'listing.dart';

class Faculty {
  const Faculty(this.name, this.departments);

  final String name;
  final List<String> departments;
}

/// Formda doldurulan ilan bilgileri; kaydederken API'ye gönderilir.
class ListingDraft {
  const ListingDraft({
    required this.type,
    required this.title,
    required this.category,
    required this.condition,
    required this.photos,
    this.price,
    this.description = '',
    this.courseName,
    this.faculty,
    this.department,
    this.meetingPlace,
    this.isUrgent = false,
    this.urgentDays,
  });

  final ListingType type;
  final String title;
  final Category category;
  final String condition;
  final List<ListingPhoto> photos;
  final double? price;
  final String description;
  final String? courseName;
  final String? faculty;
  final String? department;
  final String? meetingPlace;

  final bool isUrgent;

  /// 1, 3 veya 7 (FR-35). Düzenlemede boşsa mevcut bitiş zamanı korunur.
  final int? urgentDays;
}

/// Ürün durumu seçenekleri (FR-20).
const listingConditions = ['New', 'Like new', 'Good', 'Fair'];
