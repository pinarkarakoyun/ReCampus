import 'listing.dart';
import 'listing_detail.dart';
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

  static const _me = UserSummary(id: 'me', name: 'You');
  static const _ayse = UserSummary(
    id: 'ayse',
    name: 'Ayşe K.',
    rating: 4.8,
    reviewCount: 12,
  );
  static const _burak = UserSummary(
    id: 'burak',
    name: 'Burak S.',
    rating: 4.5,
    reviewCount: 1,
  );
  static const _deniz = UserSummary(id: 'deniz', name: 'Deniz Y.');

  final List<ListingDetail> _details = _createDetails(DateTime.now());

  int _indexOf(String id) {
    final index = _details.indexWhere((d) => d.listing.id == id);
    if (index == -1) throw const ListingNotFoundException();
    return index;
  }

  void _update(String id, Listing Function(Listing) change) {
    final index = _indexOf(id);
    final detail = _details[index];
    _details[index] = detail.withListing(change(detail.listing));
  }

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
    return _details
        .map((d) => d.listing)
        .where((l) => l.isActive)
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
  Future<ListingDetail> fetchListing(String id) async {
    await Future<void>.delayed(delay);
    return _details[_indexOf(id)];
  }

  @override
  Future<List<Listing>> fetchSimilar(String id) async {
    await Future<void>.delayed(delay);
    final current = _details[_indexOf(id)];
    return _details
        .where((d) => d.category == current.category)
        .where((d) => d.owner.id != current.owner.id)
        .map((d) => d.listing)
        .where((l) => l.isActive)
        .take(5)
        .toList();
  }

  @override
  Future<void> setFavorite(String listingId, bool isFavorite) async {
    await Future<void>.delayed(delay);
    _update(listingId, (l) => l.copyWith(isFavorite: isFavorite));
  }

  @override
  Future<void> deleteListing(String id) async {
    await Future<void>.delayed(delay);
    _details.removeAt(_indexOf(id));
  }

  @override
  Future<List<UserSummary>> fetchInterestedUsers(String listingId) async {
    await Future<void>.delayed(delay);
    return const [_burak, _deniz];
  }

  @override
  Future<void> completeListing(String id, {String? completedWithUserId}) async {
    await Future<void>.delayed(delay);
    _update(id, (l) => l.copyWith(status: l.type.completedStatus));
  }

  static List<ListingDetail> _createDetails(DateTime now) {
    DateTime ago({int days = 0, int hours = 0}) =>
        now.subtract(Duration(days: days, hours: hours));

    return [
      ListingDetail(
        listing: Listing(
          id: '1',
          title: 'Calculus Textbook, 8th Edition',
          type: ListingType.sale,
          price: 150,
          university: _bilim,
          createdAt: ago(days: 2),
          urgentUntil: now.add(const Duration(days: 1)),
        ),
        owner: _ayse,
        category: 'Books',
        condition: 'Like new',
        description:
            'Used for one semester, no highlights or missing pages. '
            'Includes the online access code (unused). '
            'Can meet on campus between classes.',
        photoCount: 3,
        courseName: 'MATH101',
        faculty: 'Engineering',
        department: 'Computer Engineering',
        meetingPlace: 'ABÜ main campus, cafeteria entrance',
      ),
      ListingDetail(
        listing: Listing(
          id: '2',
          title: 'Scientific Calculator',
          type: ListingType.wanted,
          university: _bilim,
          createdAt: ago(days: 1),
          urgentUntil: now.add(const Duration(days: 3)),
        ),
        owner: _deniz,
        category: 'Electronics',
        condition: 'Good',
        description: 'Looking for a scientific calculator for my exams.',
        photoCount: 0,
      ),
      ListingDetail(
        listing: Listing(
          id: '3',
          title: 'Study Desk',
          type: ListingType.free,
          university: _akdeniz,
          createdAt: ago(days: 3),
          urgentUntil: now.add(const Duration(days: 2)),
        ),
        owner: _burak,
        category: 'Dorm & Home',
        condition: 'Fair',
        description: 'Moving out this week. You need to pick it up yourself.',
        photoCount: 2,
      ),
      ListingDetail(
        listing: Listing(
          id: '4',
          title: 'Mini Fridge',
          type: ListingType.exchange,
          university: _keykubat,
          createdAt: ago(hours: 5),
          isFavorite: true,
        ),
        owner: _burak,
        category: 'Dorm & Home',
        condition: 'Good',
        description: 'Works well. I would like to exchange it for a desk fan.',
        photoCount: 2,
      ),
      ListingDetail(
        listing: Listing(
          id: '5',
          title: 'Linear Algebra Textbook',
          type: ListingType.sale,
          price: 120,
          university: _akdeniz,
          createdAt: ago(hours: 9),
        ),
        owner: _burak,
        category: 'Books',
        condition: 'Good',
        description: 'Some pencil notes in the first two chapters.',
        faculty: 'Engineering',
      ),
      // Acil süresi dolmuş: normal ilan gibi görünmeli.
      ListingDetail(
        listing: Listing(
          id: '6',
          title: 'Desk Lamp',
          type: ListingType.free,
          university: _alanya,
          createdAt: ago(days: 6),
          urgentUntil: ago(days: 3),
        ),
        owner: _deniz,
        category: 'Dorm & Home',
        condition: 'Good',
        description: 'Bulb included.',
      ),
      ListingDetail(
        listing: Listing(
          id: '7',
          title: 'Lab Coat',
          type: ListingType.exchange,
          university: _bilim,
          createdAt: ago(days: 4),
          isMine: true,
        ),
        owner: _me,
        category: 'Clothing',
        condition: 'Like new',
        description: 'Size M, worn twice.',
      ),
      ListingDetail(
        listing: Listing(
          id: '8',
          title: 'Wireless Headphones',
          type: ListingType.sale,
          price: 499.5,
          university: _belek,
          createdAt: ago(days: 5),
        ),
        owner: _ayse,
        category: 'Electronics',
        condition: 'Good',
        description: 'Battery lasts about 15 hours. Charging cable included.',
      ),
      ListingDetail(
        listing: Listing(
          id: '9',
          title: 'Graphing Calculator',
          type: ListingType.sale,
          price: 350,
          university: _bilim,
          createdAt: ago(days: 7),
          isMine: true,
        ),
        owner: _me,
        category: 'Electronics',
        condition: 'Like new',
        description: 'Used for one course only. Cover included.',
        photoCount: 2,
      ),
    ];
  }
}
