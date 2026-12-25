import 'listing.dart';
import 'listing_repository.dart';

/// API hazır olana kadar kullanılan sahte veri. Uygulama kapanınca sıfırlanır.
class FakeListingRepository implements ListingRepository {
  FakeListingRepository({this.delay = const Duration(milliseconds: 400)});

  /// Ağ gecikmesini taklit eder; yükleniyor durumu görülebilsin diye.
  final Duration delay;

  static const _akdeniz = University(1, 'Akdeniz University');
  static const _bilim = University(2, 'Antalya Bilim University');
  static const _keykubat = University(3, 'Alanya Alaaddin Keykubat University');
  static const _alanya = University(4, 'Alanya University');
  static const _belek = University(5, 'Antalya Belek University');

  final List<Listing> _listings = _createListings(DateTime.now());

  @override
  Future<List<University>> fetchUniversities() async {
    await Future<void>.delayed(delay);
    return const [_akdeniz, _bilim, _keykubat, _alanya, _belek];
  }

  @override
  Future<List<Listing>> fetchListings({
    ListingType? type,
    Set<int>? universityIds,
    bool urgentOnly = false,
  }) async {
    await Future<void>.delayed(delay);
    return _listings
        .where((l) => type == null || l.type == type)
        .where((l) => universityIds?.contains(l.university.id) ?? true)
        .where((l) => !urgentOnly || l.isUrgent)
        .toList()
      ..sort((a, b) {
        if (a.isUrgent != b.isUrgent) return a.isUrgent ? -1 : 1;
        return b.createdAt.compareTo(a.createdAt);
      });
  }

  @override
  Future<void> setFavorite(String listingId, bool isFavorite) async {
    await Future<void>.delayed(delay);
    final index = _listings.indexWhere((l) => l.id == listingId);
    _listings[index] = _listings[index].withFavorite(isFavorite);
  }

  static List<Listing> _createListings(DateTime now) {
    DateTime ago({int days = 0, int hours = 0}) =>
        now.subtract(Duration(days: days, hours: hours));

    return [
      Listing(
        id: '1',
        title: 'Calculus Textbook, 8th Edition',
        type: ListingType.sale,
        price: 150,
        university: _bilim,
        createdAt: ago(days: 2),
        urgentUntil: now.add(const Duration(days: 1)),
      ),
      Listing(
        id: '2',
        title: 'Scientific Calculator',
        type: ListingType.wanted,
        university: _bilim,
        createdAt: ago(days: 1),
        urgentUntil: now.add(const Duration(days: 3)),
      ),
      Listing(
        id: '3',
        title: 'Study Desk',
        type: ListingType.free,
        university: _akdeniz,
        createdAt: ago(days: 3),
        urgentUntil: now.add(const Duration(days: 2)),
      ),
      Listing(
        id: '4',
        title: 'Mini Fridge',
        type: ListingType.exchange,
        university: _keykubat,
        createdAt: ago(hours: 5),
        isFavorite: true,
      ),
      Listing(
        id: '5',
        title: 'Linear Algebra Textbook',
        type: ListingType.sale,
        price: 120,
        university: _akdeniz,
        createdAt: ago(hours: 9),
      ),
      // Acil süresi dolmuş: normal ilan gibi görünmeli.
      Listing(
        id: '6',
        title: 'Desk Lamp',
        type: ListingType.free,
        university: _alanya,
        createdAt: ago(days: 6),
        urgentUntil: ago(days: 3),
      ),
      Listing(
        id: '7',
        title: 'Lab Coat',
        type: ListingType.exchange,
        university: _bilim,
        createdAt: ago(days: 4),
        isMine: true,
      ),
      Listing(
        id: '8',
        title: 'Wireless Headphones',
        type: ListingType.sale,
        price: 499.5,
        university: _belek,
        createdAt: ago(days: 5),
      ),
    ];
  }
}
