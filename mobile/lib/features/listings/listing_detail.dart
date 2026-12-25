import 'listing.dart';

class UserSummary {
  const UserSummary({
    required this.id,
    required this.name,
    this.rating,
    this.reviewCount = 0,
  });

  final String id;
  final String name;

  /// Ortalama puan (FR-07); henüz değerlendirilmediyse boş.
  final double? rating;
  final int reviewCount;
}

/// Detay sayfasındaki tüm bilgiler (GET /listings/:id).
class ListingDetail {
  const ListingDetail({
    required this.listing,
    required this.owner,
    required this.category,
    required this.condition,
    required this.description,
    this.photoCount = 1,
    this.courseName,
    this.faculty,
    this.department,
    this.meetingPlace,
  });

  final Listing listing;
  final UserSummary owner;
  final String category;
  final String condition;
  final String description;

  /// API bağlanınca yerini fotoğraf adresleri alacak.
  final int photoCount;

  // İsteğe bağlı alanlar (FR-25, FR-30)
  final String? courseName;
  final String? faculty;
  final String? department;
  final String? meetingPlace;

  /// "Engineering > Computer Engineering" ya da yalnızca "Engineering".
  String? get academicField =>
      faculty == null ? null : [faculty, ?department].join(' > ');

  ListingDetail withListing(Listing listing) => ListingDetail(
    listing: listing,
    owner: owner,
    category: category,
    condition: condition,
    description: description,
    photoCount: photoCount,
    courseName: courseName,
    faculty: faculty,
    department: department,
    meetingPlace: meetingPlace,
  );
}
