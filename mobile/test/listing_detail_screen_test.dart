import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recampus/core/router/app_router.dart';
import 'package:recampus/core/router/app_routes.dart';
import 'package:recampus/core/session/session.dart';
import 'package:recampus/features/listings/fake_listing_repository.dart';
import 'package:recampus/features/listings/listing.dart';
import 'package:recampus/features/listings/listing_card.dart';
import 'package:recampus/features/listings/listing_detail.dart';
import 'package:recampus/features/listings/listing_detail_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestRepository extends FakeListingRepository {
  _TestRepository() : super(delay: Duration.zero);

  bool isOffline = false;
  bool isSimilarDown = false;
  final completedWith = <String?>[];

  @override
  Future<ListingDetail> fetchListing(String id) {
    if (isOffline) throw Exception('offline');
    return super.fetchListing(id);
  }

  @override
  Future<List<Listing>> fetchSimilar(String id) {
    if (isSimilarDown) throw Exception('AI service down');
    return super.fetchSimilar(id);
  }

  @override
  Future<void> deleteListing(String id) {
    if (isOffline) throw Exception('offline');
    return super.deleteListing(id);
  }

  @override
  Future<void> completeListing(String id, {String? completedWithUserId}) {
    completedWith.add(completedWithUserId);
    return super.completeListing(id, completedWithUserId: completedWithUserId);
  }
}

void main() {
  const book = '1',
      wanted = '2',
      fridge = '4',
      myCoat = '7',
      myCalculator = '9';

  late _TestRepository repository;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    repository = _TestRepository();
  });

  /// Gerçek router ile ana sayfadan ilan detayını açar.
  Future<void> openListing(WidgetTester tester, String id) async {
    tester.view.physicalSize = const Size(360, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final session = Session()..signIn();
    final router = createRouter(session, repository);
    addTearDown(session.dispose);
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    router.push(AppRoutes.listing(id));
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Finder inDetail(Finder finder) =>
      find.descendant(of: find.byType(ListingDetailScreen), matching: finder);

  testWidgets('shows all details of a sale listing', (tester) async {
    await openListing(tester, book);
    for (final text in [
      'Calculus Textbook, 8th Edition',
      '150 TL',
      'Books',
      'Like new',
      'MATH101',
      'Engineering > Computer Engineering',
      'ABÜ main campus, cafeteria entrance',
      '2 days ago',
      'Ayşe K.',
      '★ 4.8 · 12 reviews',
    ]) {
      expect(inDetail(find.text(text)), findsOneWidget, reason: text);
    }
    expect(find.bySemanticsLabel('Photo 1 of 3'), findsOneWidget);
  });

  testWidgets('optional fields are hidden when empty', (tester) async {
    await openListing(tester, wanted);
    for (final label in ['Course', 'Academic field', 'Meeting place']) {
      expect(find.text(label), findsNothing);
    }
    expect(find.text('No photo'), findsOneWidget);
    expect(find.text('No reviews yet'), findsOneWidget);
  });

  testWidgets('buyer cannot edit; can offer only on exchanges', (tester) async {
    await openListing(tester, book);
    expect(find.text('Edit'), findsNothing);
    expect(find.text('Delete listing'), findsNothing);
    expect(find.text('Message Seller'), findsOneWidget);
    expect(find.text('Offer Exchange'), findsNothing);
  });

  testWidgets('exchange listing offers an exchange', (tester) async {
    await openListing(tester, fridge);
    expect(find.text('Offer Exchange'), findsOneWidget);
  });

  testWidgets('owner has no heart, message or offer button', (tester) async {
    await openListing(tester, myCoat);
    expect(find.text('My listing'), findsOneWidget);
    expect(find.text('Status: Active'), findsOneWidget);
    expect(inDetail(find.byTooltip('Add to favorites')), findsNothing);
    expect(find.text('Message Seller'), findsNothing);
    expect(find.text('Offer Exchange'), findsNothing);
    await tap(tester, find.text('Edit'));
    expect(find.text('Edit Listing'), findsOneWidget);
  });

  testWidgets('similar listings share the category', (tester) async {
    await openListing(tester, book);
    final titles = [
      for (final card in tester.widgetList<ListingCard>(
        inDetail(find.byType(ListingCard)),
      ))
        card.listing.title,
    ];
    expect(titles, ['Linear Algebra Textbook']);
  });

  testWidgets('page works when similar listings fail', (tester) async {
    repository.isSimilarDown = true;
    await openListing(tester, book);
    expect(inDetail(find.text('150 TL')), findsOneWidget);
    expect(find.text('Similar listings'), findsNothing);
  });

  testWidgets('home shows changes made in the detail', (tester) async {
    await openListing(tester, book);
    await tap(tester, find.byType(BackButton));

    await tap(tester, find.text('Scientific Calculator'));
    await tap(tester, inDetail(find.byTooltip('Add to favorites')).first);
    await tap(tester, find.byType(BackButton));
    final card = tester
        .widgetList<ListingCard>(find.byType(ListingCard))
        .firstWhere((c) => c.listing.id == wanted);
    expect(card.listing.isFavorite, isTrue);

    await tap(tester, find.text('Lab Coat'));
    await tap(tester, find.text('Delete listing'));
    await tap(tester, find.widgetWithText(FilledButton, 'Delete'));
    expect(find.text('Lab Coat'), findsNothing);
  });

  testWidgets('delete asks first, then returns home', (tester) async {
    await openListing(tester, myCoat);
    await tap(tester, find.text('Delete listing'));
    await tap(tester, find.text('Cancel'));
    expect(find.text('My listing'), findsOneWidget);

    await tap(tester, find.text('Delete listing'));
    await tap(tester, find.widgetWithText(FilledButton, 'Delete'));
    expect(find.text('RECAMPUS'), findsOneWidget);
    expect(find.text('Listing deleted.'), findsOneWidget);
  });

  testWidgets('failed delete keeps the listing open', (tester) async {
    await openListing(tester, myCoat);
    repository.isOffline = true;
    await tap(tester, find.text('Delete listing'));
    await tap(tester, find.widgetWithText(FilledButton, 'Delete'));
    expect(find.textContaining('Could not delete'), findsOneWidget);
    expect(find.text('My listing'), findsOneWidget);
  });

  testWidgets('sold listing records the buyer and closes', (tester) async {
    await openListing(tester, myCalculator);
    await tap(tester, find.text('Mark as Sold'));
    await tap(tester, find.text('Burak S.'));
    await tap(tester, find.widgetWithText(FilledButton, 'Mark as Sold').last);
    expect(repository.completedWith, ['burak']);
    expect(find.text('Status: Sold'), findsOneWidget);
    expect(find.text('Edit'), findsNothing);
    expect(find.text('Delete listing'), findsNothing);
  });

  testWidgets('listing can be sold to someone not listed', (tester) async {
    await openListing(tester, myCalculator);
    await tap(tester, find.text('Mark as Sold'));
    await tap(tester, find.text('Someone else'));
    await tap(tester, find.widgetWithText(FilledButton, 'Mark as Sold').last);
    expect(repository.completedWith, [null]);
    expect(find.text('Status: Sold'), findsOneWidget);
  });

  testWidgets('exchange completes without asking who', (tester) async {
    await openListing(tester, myCoat);
    await tap(tester, find.text('Mark as Exchanged'));
    expect(find.text('Who got this item?'), findsNothing);
    await tap(
      tester,
      find.widgetWithText(FilledButton, 'Mark as Exchanged').last,
    );
    expect(find.text('Status: Exchanged'), findsOneWidget);
  });

  testWidgets('missing listing offers to go back', (tester) async {
    await openListing(tester, 'deleted');
    expect(find.text('This listing is no longer available.'), findsOneWidget);
    await tap(tester, find.text('Go back'));
    expect(find.text('RECAMPUS'), findsOneWidget);
  });

  testWidgets('failed load can be retried', (tester) async {
    repository.isOffline = true;
    await openListing(tester, book);
    repository.isOffline = false;
    await tap(tester, find.text('Try again'));
    expect(inDetail(find.text('150 TL')), findsOneWidget);
  });

  testWidgets('large text does not overflow', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await openListing(tester, fridge);
    expect(tester.takeException(), isNull);
  });

  test('timeAgo', () {
    final now = DateTime(2027, 1, 10, 12);
    String ago(Duration d) => timeAgo(now.subtract(d), now);
    expect(ago(const Duration(seconds: 20)), 'Just now');
    expect(ago(const Duration(minutes: 1)), '1 minute ago');
    expect(ago(const Duration(hours: 5)), '5 hours ago');
    expect(ago(const Duration(days: 1, hours: 3)), '1 day ago');
  });
}
