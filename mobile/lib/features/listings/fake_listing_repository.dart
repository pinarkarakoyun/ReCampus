import 'package:flutter/foundation.dart' show ChangeNotifier, Listenable;

import 'listing.dart';
import 'listing_detail.dart';
import 'listing_draft.dart';
import 'listing_filters.dart';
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

  static const _books = Category(1, 'Books');
  static const _electronics = Category(2, 'Electronics');
  static const _dorm = Category(3, 'Dorm & Home');
  static const _stationery = Category(4, 'Stationery');
  static const _clothing = Category(5, 'Clothing');
  static const _sports = Category(6, 'Sports Equipment');
  static const _other = Category(7, 'Other');

  /// Yapay zekâ servisi yerine basit kelime eşleştirme.
  static const _keywords = {
    'book': _books,
    'notes': _books,
    'calculator': _electronics,
    'headphones': _electronics,
    'charger': _electronics,
    'laptop': _electronics,
    'desk': _dorm,
    'lamp': _dorm,
    'fridge': _dorm,
    'chair': _dorm,
    'pen': _stationery,
    'coat': _clothing,
    'jacket': _clothing,
    'ball': _sports,
    'racket': _sports,
  };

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

  final _changes = _ChangeNotifier();
  int _nextId = 100;

  @override
  Listenable get changes => _changes;

  int _indexOf(String id) {
    final index = _details.indexWhere((d) => d.listing.id == id);
    if (index == -1) throw const ListingNotFoundException();
    return index;
  }

  void _update(String id, Listing Function(Listing) change) {
    final index = _indexOf(id);
    final detail = _details[index];
    _details[index] = detail.withListing(change(detail.listing));
    _changes.notify();
  }

  @override
  Future<List<University>> fetchUniversities() async {
    await Future<void>.delayed(delay);
    return const [_akdeniz, _bilim, _keykubat, _alanya, _belek];
  }

  @override
  Future<List<Category>> fetchCategories() async {
    await Future<void>.delayed(delay);
    return const [
      _books,
      _electronics,
      _dorm,
      _stationery,
      _clothing,
      _sports,
      _other,
    ];
  }

  @override
  Future<List<Faculty>> fetchFaculties() async {
    await Future<void>.delayed(delay);
    return const [
      Faculty('Engineering', [
        'Computer Engineering',
        'Civil Engineering',
        'Electrical and Electronics Engineering',
        'Industrial Engineering',
      ]),
      Faculty('Economics and Administrative Sciences', [
        'Business Administration',
        'Economics',
        'Political Science and International Relations',
      ]),
      Faculty('Law', ['Law']),
      Faculty('Fine Arts and Architecture', [
        'Architecture',
        'Interior Architecture',
      ]),
    ];
  }

  @override
  Future<Category?> suggestCategory(String title) async {
    await Future<void>.delayed(delay);
    final words = title.toLowerCase().split(RegExp(r'[^a-z]+'));
    for (final MapEntry(:key, :value) in _keywords.entries) {
      if (words.any((w) => w == key || w == '${key}s' || w == 'text$key')) {
        return value;
      }
    }
    return null;
  }

  @override
  Future<String> createListing(ListingDraft draft) async {
    await Future<void>.delayed(delay);
    final id = '${_nextId++}';
    _details.add(_fromDraft(draft, id: id, createdAt: DateTime.now()));
    _changes.notify();
    return id;
  }

  @override
  Future<void> updateListing(String id, ListingDraft draft) async {
    await Future<void>.delayed(delay);
    final index = _indexOf(id);
    final old = _details[index].listing;
    _details[index] = _fromDraft(
      draft,
      id: id,
      createdAt: old.createdAt,
      oldUrgentUntil: old.urgentUntil,
    );
    _changes.notify();
  }

  static ListingDetail _fromDraft(
    ListingDraft draft, {
    required String id,
    required DateTime createdAt,
    DateTime? oldUrgentUntil,
  }) {
    final days = draft.urgentDays;
    return ListingDetail(
      listing: Listing(
        id: id,
        title: draft.title,
        type: draft.type,
        university: _bilim,
        createdAt: createdAt,
        cover: draft.photos.firstOrNull,
        price: draft.price,
        urgentUntil: !draft.isUrgent
            ? null
            : days == null
            ? oldUrgentUntil
            : DateTime.now().add(Duration(days: days)),
        isMine: true,
      ),
      owner: _me,
      category: draft.category,
      condition: draft.condition,
      description: draft.description,
      photos: draft.photos,
      courseName: draft.courseName,
      faculty: draft.faculty,
      department: draft.department,
      meetingPlace: draft.meetingPlace,
    );
  }

  @override
  Future<List<Listing>> fetchListings(ListingFilters filters) async {
    await Future<void>.delayed(delay);
    return _details
        .where((d) => d.listing.isActive && _matches(d, filters))
        .map((d) => d.listing)
        .toList()
      ..sort((a, b) {
        if (a.isUrgent != b.isUrgent) return a.isUrgent ? -1 : 1;
        return b.createdAt.compareTo(a.createdAt);
      });
  }

  static bool _matches(ListingDetail detail, ListingFilters filters) {
    final listing = detail.listing;
    final price = listing.price;
    final query = filters.query.toLowerCase();
    bool isSame(Object? filter, Object? value) =>
        filter == null || filter == value;

    return [
          listing.title,
          detail.description,
          ?detail.courseName,
        ].any((text) => text.toLowerCase().contains(query)) &&
        isSame(filters.type, listing.type) &&
        isSame(filters.category?.id, detail.category.id) &&
        isSame(filters.condition, detail.condition) &&
        isSame(filters.faculty, detail.faculty) &&
        isSame(filters.department, detail.department) &&
        (filters.universityIds?.contains(listing.university.id) ?? true) &&
        (!filters.urgentOnly || listing.isUrgent) &&
        (price == null ||
            price >= (filters.minPrice ?? 0) &&
                price <= (filters.maxPrice ?? double.infinity));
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
        .where((d) => d.category.id == current.category.id)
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
    _changes.notify();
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
        category: _books,
        condition: 'Like new',
        description:
            'Used for one semester, no highlights or missing pages. '
            'Includes the online access code (unused). '
            'Can meet on campus between classes.',
        photos: const [ListingPhoto(), ListingPhoto(), ListingPhoto()],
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
        category: _electronics,
        condition: 'Good',
        description: 'Looking for a scientific calculator for my exams.',
        photos: const [],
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
        category: _dorm,
        condition: 'Fair',
        description: 'Moving out this week. You need to pick it up yourself.',
        photos: const [ListingPhoto(), ListingPhoto()],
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
        category: _dorm,
        condition: 'Good',
        description: 'Works well. I would like to exchange it for a desk fan.',
        photos: const [ListingPhoto(), ListingPhoto()],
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
        photos: const [ListingPhoto()],
        category: _books,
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
        photos: const [ListingPhoto()],
        category: _dorm,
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
        photos: const [ListingPhoto()],
        category: _clothing,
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
        photos: const [ListingPhoto()],
        category: _electronics,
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
        category: _electronics,
        condition: 'Like new',
        description: 'Used for one course only. Cover included.',
        photos: const [ListingPhoto(), ListingPhoto()],
      ),
    ];
  }
}

class _ChangeNotifier extends ChangeNotifier {
  void notify() => notifyListeners();
}
