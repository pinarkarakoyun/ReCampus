import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:recampus/features/home/university_filter.dart';
import 'package:recampus/features/listings/fake_listing_repository.dart';
import 'package:recampus/features/listings/listing.dart';
import 'package:recampus/features/listings/listing_card.dart';
import 'package:recampus/features/listings/listing_draft.dart';
import 'package:recampus/features/listings/listing_filters.dart';
import 'package:recampus/features/search/filters_screen.dart';
import 'package:recampus/features/search/search_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestRepository extends FakeListingRepository {
  _TestRepository() : super(delay: Duration.zero);

  bool isOffline = false;
  final queries = <String>[];

  @override
  Future<List<Listing>> fetchListings(ListingFilters filters) {
    if (isOffline) throw Exception('offline');
    queries.add(filters.query);
    return super.fetchListings(filters);
  }

  @override
  Future<List<Category>> fetchCategories() async {
    if (isOffline) throw Exception('offline');
    return super.fetchCategories();
  }
}

void main() {
  const calculus = 'Calculus Textbook, 8th Edition';

  late _TestRepository repository;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    repository = _TestRepository();
  });

  Future<void> openSearch(WidgetTester tester) async {
    // Tüm kartların ve filtrelerin sığdığı uzun bir ekran.
    tester.view.physicalSize = const Size(400, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: '/search',
      routes: [
        GoRoute(
          path: '/search',
          builder: (_, _) => SearchScreen(repository: repository),
          routes: [
            GoRoute(
              path: 'filters',
              builder: (_, state) => FiltersScreen(
                repository: repository,
                initial: state.extra! as ListingFilters,
              ),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    // Filtre ekranı sonuçları 300 ms bekleyip sayar.
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
  }

  Future<void> search(WidgetTester tester, String text) async {
    await tester.enterText(find.byType(TextField), text);
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();
  }

  Future<void> enterPrice(WidgetTester tester, String key, String text) async {
    await tester.enterText(find.byKey(Key(key)), text);
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
  }

  Future<void> openFilters(WidgetTester tester) =>
      tap(tester, find.textContaining('Filters'));

  Future<void> choose(WidgetTester tester, String key, String value) async {
    await tap(tester, find.byKey(Key(key)));
    await tap(tester, find.text(value).last);
  }

  Finder chip(String label) => find.widgetWithText(ChoiceChip, label);
  Finder remove(String label) => find.byTooltip('Remove filter: $label');
  Finder show(int count) =>
      find.text('Show $count result${count == 1 ? '' : 's'}');

  List<String> shownTitles(WidgetTester tester) => [
    for (final card in tester.widgetList<ListingCard>(find.byType(ListingCard)))
      card.listing.title,
  ];

  testWidgets('starts with every active listing', (tester) async {
    await openSearch(tester);
    expect(find.text('9 listings'), findsOneWidget);
    expect(find.text('Clear filters'), findsNothing);
  });

  testWidgets('keyword is searched in title, description and course', (
    tester,
  ) async {
    await openSearch(tester);
    await search(tester, ' CALCULUS ');
    expect(shownTitles(tester), [calculus]);
    expect(find.text('1 result for "CALCULUS"'), findsOneWidget);

    await search(tester, 'pencil notes');
    expect(shownTitles(tester), ['Linear Algebra Textbook']);
    await search(tester, 'math101'); // TC-25-01
    expect(shownTitles(tester), [calculus]);

    await tap(tester, find.byTooltip('Clear search'));
    expect(shownTitles(tester), hasLength(9));
  });

  testWidgets('waits until typing pauses', (tester) async {
    await openSearch(tester);
    for (final text in ['d', 'de', 'desk']) {
      await tester.enterText(find.byType(TextField), text);
      await tester.pump(const Duration(milliseconds: 100));
    }
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pumpAndSettle();
    expect(repository.queries, ['', 'desk']);
  });

  testWidgets('keyword and filters work together (TC-24-01)', (tester) async {
    final category = (await tester.runAsync(repository.fetchCategories))!
        .firstWhere((c) => c.name == 'Books');
    Future<void> add(String title, ListingType type, String condition) =>
        tester.runAsync(
          () => repository.createListing(
            ListingDraft(
              type: type,
              title: title,
              category: category,
              condition: condition,
              photos: const [],
            ),
          ),
        );
    await add('Calculus Solutions', ListingType.exchange, 'Like new');
    await add('Calculus Notes', ListingType.exchange, 'Fair');
    await add('Physics Book', ListingType.exchange, 'Like new');

    await openSearch(tester);
    await search(tester, 'calculus');
    expect(shownTitles(tester), hasLength(3));
    await openFilters(tester);
    await choose(tester, 'category', 'Books');
    await tap(tester, chip('Exchange'));
    await tap(tester, chip('Like new'));
    await tap(tester, show(1));

    expect(shownTitles(tester), ['Calculus Solutions']);
    expect(find.text('Filters (3)'), findsOneWidget);
    await tap(tester, remove('Like new'));
    expect(shownTitles(tester), hasLength(2));
    expect(find.text('Filters (2)'), findsOneWidget);

    // Ekran yeniden açılınca kalan seçimler duruyor.
    await openFilters(tester);
    expect(tester.widget<ChoiceChip>(chip('Exchange')).selected, isTrue);
    expect(tester.widget<ChoiceChip>(chip('Like new')).selected, isFalse);
    expect(find.text('Books'), findsOneWidget);
  });

  testWidgets('no results can be cleared (TC-24-02)', (tester) async {
    await openSearch(tester);
    await search(tester, 'zzz');
    expect(find.textContaining('No results found'), findsOneWidget);
    await tap(tester, find.text('Clear filters'));
    expect(shownTitles(tester), hasLength(9));
    expect(find.text('zzz'), findsNothing);
  });

  testWidgets('price range only affects sale listings', (tester) async {
    await openSearch(tester);
    await openFilters(tester);
    await enterPrice(tester, 'Min', '130');
    await enterPrice(tester, 'Max', '100');
    expect(find.textContaining('Min is higher'), findsOneWidget);
    await tap(tester, find.text('Show results')); // pasif
    expect(find.byType(FiltersScreen), findsOneWidget);

    await enterPrice(tester, 'Max', '200,5');
    await tap(tester, show(6));
    // 4 satış ilanından yalnızca 150 TL olan; diğer türler kalır.
    expect(shownTitles(tester), contains(calculus));
    expect(shownTitles(tester), contains('Study Desk'));
    expect(shownTitles(tester), isNot(contains('Graphing Calculator')));
    expect(remove('130 TL – 200.50 TL'), findsOneWidget);

    // Satış dışında bir tür seçilince fiyat alanı kalkar.
    await openFilters(tester);
    expect(find.text('200.50'), findsOneWidget);
    await tap(tester, chip('Free'));
    expect(find.byKey(const Key('Min')), findsNothing);
    await tap(tester, show(2));
    expect(find.text('Filters (1)'), findsOneWidget);
  });

  testWidgets('faculty and department filter (TC-25-01)', (tester) async {
    await openSearch(tester);
    await openFilters(tester);
    await choose(tester, 'faculty', 'Engineering');
    expect(show(2), findsOneWidget);
    await tap(tester, find.byKey(const ValueKey('department of Engineering')));
    await tap(tester, find.text('Computer Engineering').last);
    await tap(tester, show(1));
    expect(shownTitles(tester), [calculus]);
    await tap(tester, remove('Computer Engineering'));
    expect(shownTitles(tester), hasLength(9));
  });

  testWidgets('universities and urgent filter; choice is saved (TC-34-02)', (
    tester,
  ) async {
    await openSearch(tester);
    await openFilters(tester);
    await tap(tester, find.text('Akdeniz University'));
    await tap(tester, find.text('Antalya Bilim University'));
    await tap(tester, find.byType(Switch));
    await tap(tester, show(3));
    expect(remove('2 universities'), findsOneWidget);
    expect(remove('Urgent only'), findsOneWidget);
    expect(await tester.runAsync(UniversityFilterStore.load), {1, 2});
  });

  testWidgets('university choice made on another tab is applied', (
    tester,
  ) async {
    await openSearch(tester);
    unawaited(UniversityFilterStore.save({1}));
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pumpAndSettle();
    expect(shownTitles(tester), ['Study Desk', 'Linear Algebra Textbook']);
    expect(remove('Akdeniz University'), findsOneWidget);
  });

  testWidgets('clearing on the filter screen resets every field', (
    tester,
  ) async {
    await openSearch(tester);
    await search(tester, 'desk');
    await openFilters(tester);
    await choose(tester, 'category', 'Electronics');
    await enterPrice(tester, 'Min', '10');
    await tap(tester, find.text('Clear filters'));
    expect(find.text('Any category'), findsOneWidget);
    expect(find.text('10'), findsNothing);
    // Arama kelimesi korunur: Study Desk, Desk Lamp, Mini Fridge (açıklama).
    await tap(tester, show(3));
    expect(find.text('Filters'), findsOneWidget);
  });

  testWidgets('leaving the filter screen changes nothing', (tester) async {
    await openSearch(tester);
    await openFilters(tester);
    await tap(tester, chip('Free'));
    await tap(tester, find.byType(BackButton));
    expect(shownTitles(tester), hasLength(9));
    expect(find.text('Filters'), findsOneWidget);
  });

  testWidgets('failed loads can be retried', (tester) async {
    await openSearch(tester);
    repository.isOffline = true;
    await search(tester, 'desk');
    expect(find.textContaining('Could not load listings'), findsOneWidget);
    await openFilters(tester);
    expect(find.textContaining('Could not load the filters'), findsOneWidget);
    repository.isOffline = false;
    await tap(tester, find.text('Try again'));
    await tap(tester, show(3));
    expect(shownTitles(tester), hasLength(3));
  });

  testWidgets('large text does not overflow', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await openSearch(tester);
    await search(tester, 'desk');
    expect(tester.takeException(), isNull);
    await openFilters(tester);
    expect(tester.takeException(), isNull);
  });
}
