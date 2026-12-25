import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recampus/features/home/home_screen.dart';
import 'package:recampus/features/listings/fake_listing_repository.dart';
import 'package:recampus/features/listings/listing.dart';
import 'package:recampus/features/listings/listing_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// [isOffline] açıkken her istek hata verir.
class _FlakyRepository extends FakeListingRepository {
  _FlakyRepository() : super(delay: Duration.zero);

  bool isOffline = false;

  @override
  Future<List<Listing>> fetchListings({
    ListingType? type,
    Set<int>? universityIds,
    bool urgentOnly = false,
  }) {
    if (isOffline) throw Exception('offline');
    return super.fetchListings(
      type: type,
      universityIds: universityIds,
      urgentOnly: urgentOnly,
    );
  }

  @override
  Future<void> setFavorite(String listingId, bool isFavorite) {
    if (isOffline) throw Exception('offline');
    return super.setFavorite(listingId, isFavorite);
  }
}

void main() {
  late _FlakyRepository repository;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    repository = _FlakyRepository();
  });

  Future<void> openHome(WidgetTester tester) async {
    // Tüm kartların ekrana sığdığı, telefon genişliğinde uzun bir ekran.
    tester.view.physicalSize = const Size(360, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        key: UniqueKey(),
        home: HomeScreen(repository: repository),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  List<String> shownTitles(WidgetTester tester) => [
    for (final card in tester.widgetList<ListingCard>(find.byType(ListingCard)))
      card.listing.title,
  ];

  Finder inCard(String title, Finder finder) => find.descendant(
    of: find.ancestor(of: find.text(title), matching: find.byType(ListingCard)),
    matching: finder,
  );

  testWidgets('urgent listings come first, then newest to oldest', (
    tester,
  ) async {
    await openHome(tester);
    expect(shownTitles(tester), [
      'Scientific Calculator',
      'Calculus Textbook, 8th Edition',
      'Study Desk',
      'Mini Fridge',
      'Linear Algebra Textbook',
      'Lab Coat',
      'Wireless Headphones',
      'Desk Lamp',
      'Graphing Calculator',
    ]);
  });

  testWidgets('cards show type, urgency, price and university', (tester) async {
    await openHome(tester);
    const book = 'Calculus Textbook, 8th Edition';
    for (final text in [
      'Sale',
      'Urgent Sale',
      '150 TL',
      'Antalya Bilim University',
    ]) {
      expect(inCard(book, find.text(text)), findsOneWidget);
    }
    // Takas ilanında fiyat, süresi dolmuş ilanda acil rozeti olmaz.
    expect(inCard('Mini Fridge', find.textContaining('TL')), findsNothing);
    expect(inCard('Desk Lamp', find.textContaining('Urgent')), findsNothing);
  });

  testWidgets('type and urgent filters work together', (tester) async {
    await openHome(tester);
    await tap(tester, find.widgetWithText(ChoiceChip, 'Free'));
    expect(shownTitles(tester), ['Study Desk', 'Desk Lamp']);
    await tap(tester, find.text('Urgent only'));
    expect(shownTitles(tester), ['Study Desk']);
  });

  testWidgets('no match offers to clear the filters', (tester) async {
    await openHome(tester);
    await tap(tester, find.text('Urgent only'));
    await tap(tester, find.widgetWithText(ChoiceChip, 'Exchange'));
    expect(find.text('No listings match your filters.'), findsOneWidget);
    await tap(tester, find.text('Clear filters'));
    expect(shownTitles(tester), hasLength(9));
  });

  testWidgets('university choice is remembered on next launch', (tester) async {
    await openHome(tester);
    await tap(tester, find.text('Universities (5)'));
    for (final name in [
      'Antalya Bilim University',
      'Alanya Alaaddin Keykubat University',
      'Alanya University',
      'Antalya Belek University',
    ]) {
      await tap(tester, find.widgetWithText(CheckboxListTile, name));
    }
    await tap(tester, find.text('Show listings'));
    expect(shownTitles(tester), ['Study Desk', 'Linear Algebra Textbook']);

    await openHome(tester);
    expect(find.text('Universities (1)'), findsOneWidget);
    expect(shownTitles(tester), ['Study Desk', 'Linear Algebra Textbook']);
  });

  testWidgets('heart adds and removes a favorite', (tester) async {
    await openHome(tester);
    final add = inCard('Study Desk', find.byTooltip('Add to favorites'));
    final remove = inCard(
      'Study Desk',
      find.byTooltip('Remove from favorites'),
    );
    await tap(tester, add);
    expect(remove, findsOneWidget);
    await tap(tester, remove);
    expect(add, findsOneWidget);
  });

  testWidgets('own listing has no heart', (tester) async {
    await openHome(tester);
    expect(inCard('Lab Coat', find.byType(IconButton)), findsNothing);
  });

  testWidgets('failed favorite is undone with a message', (tester) async {
    await openHome(tester);
    repository.isOffline = true;
    final add = inCard('Study Desk', find.byTooltip('Add to favorites'));
    await tap(tester, add);
    expect(add, findsOneWidget);
    expect(find.textContaining('Could not update favorites'), findsOneWidget);
  });

  testWidgets('failed load can be retried', (tester) async {
    repository.isOffline = true;
    await openHome(tester);
    expect(find.textContaining('Could not load listings'), findsOneWidget);
    repository.isOffline = false;
    await tap(tester, find.text('Try again'));
    expect(shownTitles(tester), hasLength(9));
  });

  testWidgets('large text does not overflow', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await openHome(tester);
    expect(tester.takeException(), isNull);
  });
}
