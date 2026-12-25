import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:image/image.dart' as img;
import 'package:recampus/features/listings/fake_listing_repository.dart';
import 'package:recampus/features/listings/listing.dart';
import 'package:recampus/features/listings/listing_detail.dart';
import 'package:recampus/features/listings/listing_draft.dart';
import 'package:recampus/features/listings/listing_form_screen.dart';
import 'package:recampus/features/listings/listing_photo_view.dart';
import 'package:recampus/features/listings/photo_picker.dart';

final _photo = img.encodeJpg(img.Image(width: 4, height: 4));

class _FakePicker extends PhotoPicker {
  PickedPhotos next = (photos: [_photo], problems: []);
  int? lastLimit;

  @override
  Future<PickedPhotos> pick({
    required bool fromCamera,
    required int limit,
  }) async {
    lastLimit = limit;
    return next;
  }
}

class _TestRepository extends FakeListingRepository {
  _TestRepository() : super(delay: Duration.zero);

  bool isOffline = false;
  bool isSuggestionStuck = false;
  final created = <ListingDraft>[];

  @override
  Future<Category?> suggestCategory(String title) => isSuggestionStuck
      ? Completer<Category?>().future
      : super.suggestCategory(title);

  @override
  Future<String> createListing(ListingDraft draft) {
    if (isOffline) throw Exception('offline');
    created.add(draft);
    return super.createListing(draft);
  }
}

void main() {
  const mySale = '9', myExchange = '7', notMine = '1';

  late _TestRepository repository;
  late _FakePicker picker;

  setUp(() {
    repository = _TestRepository();
    picker = _FakePicker();
  });

  Future<void> openForm(WidgetTester tester, {String? id}) async {
    tester.view.physicalSize = const Size(400, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: Text('Start')),
        ),
        GoRoute(
          path: '/form',
          builder: (_, _) => ListingFormScreen(
            repository: repository,
            listingId: id,
            photoPicker: picker,
          ),
        ),
        GoRoute(
          path: '/listings/:id',
          builder: (_, state) =>
              Scaffold(body: Text('Detail ${state.pathParameters['id']}')),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    router.push('/form');
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  Future<void> choose(WidgetTester tester, String key, String value) async {
    await tap(tester, find.byKey(Key(key)));
    await tap(tester, find.text(value).last);
  }

  Future<void> addPhoto(WidgetTester tester) async {
    await tap(tester, find.bySemanticsLabel('Add photo'));
    await tap(tester, find.text('Choose from gallery'));
  }

  /// Başlığı yazar ve kategori önerisi için gereken süreyi bekler.
  Future<void> enterTitle(WidgetTester tester, String title) async {
    await tester.enterText(find.byKey(const Key('title')), title);
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pumpAndSettle();
  }

  /// Test saati sahte olduğu için depo gerçek zamanda (runAsync) okunur.
  Future<ListingDetail> saved(WidgetTester tester, String id) async =>
      (await tester.runAsync(() => repository.fetchListing(id)))!;

  Finder type(String label) => find.widgetWithText(ChoiceChip, label);
  Finder photos() => find.byType(ListingPhotoView);
  Category? category(WidgetTester tester) => tester
      .state<FormFieldState<Category>>(find.byKey(const Key('category')))
      .value;

  testWidgets('sale listing is published (TC-20-01)', (tester) async {
    await openForm(tester);
    await addPhoto(tester);
    await enterTitle(tester, '  Physics Textbook ');
    await choose(tester, 'condition', 'Good');
    await tester.enterText(find.byKey(const Key('price')), '149,50');
    await tap(tester, find.text('Publish'));

    expect(find.text('Detail 100'), findsOneWidget);
    final ListingDetail(:listing) = await saved(tester, '100');
    expect(listing.title, 'Physics Textbook');
    expect(listing.price, 149.5);
    expect(listing.cover?.bytes, _photo);
    expect(listing.isMine, isTrue);
  });

  testWidgets('missing fields are marked, form is kept (TC-20-02)', (
    tester,
  ) async {
    await openForm(tester);
    await tester.enterText(find.byKey(const Key('description')), 'Clean');
    await tap(tester, find.text('Publish'));
    for (final error in [
      'Add at least one photo.',
      'Enter a title.',
      'Choose a category.',
      'Choose a condition.',
      'Enter a price.',
    ]) {
      expect(find.text(error), findsOneWidget);
    }
    expect(find.text('Clean'), findsOneWidget);
    expect(repository.created, isEmpty);
  });

  testWidgets('exchange has no price (TC-20-03)', (tester) async {
    await openForm(tester);
    await tester.enterText(find.byKey(const Key('price')), '99');
    await tap(tester, type('Exchange'));
    expect(find.byKey(const Key('price')), findsNothing);
    await addPhoto(tester);
    await enterTitle(tester, 'Desk');
    await choose(tester, 'condition', 'New');
    await tap(tester, find.text('Publish'));
    expect(repository.created.single.price, isNull);
  });

  testWidgets('zero price is refused', (tester) async {
    await openForm(tester);
    await tester.enterText(find.byKey(const Key('price')), '0');
    await tap(tester, find.text('Publish'));
    expect(find.textContaining('above 0'), findsOneWidget);
  });

  testWidgets('photos can be added and removed (TC-21-01)', (tester) async {
    await openForm(tester);
    picker.next = (
      photos: [_photo, Uint8List.fromList(_photo), _photo],
      problems: [],
    );
    await addPhoto(tester);
    expect(photos(), findsNWidgets(3));
    expect(find.text('Cover'), findsOneWidget);
    await tap(tester, find.byTooltip('Remove photo 2'));
    expect(photos(), findsNWidgets(2));
  });

  testWidgets('sixth photo is refused with a reason (TC-21-02)', (
    tester,
  ) async {
    await openForm(tester);
    picker.next = (photos: List.filled(4, _photo), problems: []);
    await addPhoto(tester);
    picker.next = (photos: [_photo], problems: ['"a.gif" is not a JPG.']);
    await addPhoto(tester);
    expect(picker.lastLimit, 1);
    expect(find.text('"a.gif" is not a JPG.'), findsOneWidget);

    await tap(tester, find.bySemanticsLabel('Add photo'));
    expect(find.text(tooManyPhotosMessage), findsOneWidget);
    expect(photos(), findsNWidgets(5));
  });

  testWidgets('wanted needs no photo (TC-21-03)', (tester) async {
    await openForm(tester);
    await tap(tester, type('Wanted'));
    await enterTitle(tester, 'Calculator');
    await choose(tester, 'condition', 'Good');
    await tap(tester, find.text('Publish'));
    expect(repository.created.single.photos, isEmpty);
  });

  testWidgets('category is suggested but can be changed (TC-52-01)', (
    tester,
  ) async {
    await openForm(tester);
    await enterTitle(tester, 'Calculus Textbook');
    expect(category(tester)?.name, 'Books');

    await choose(tester, 'category', 'Other');
    await enterTitle(tester, 'Desk Lamp');
    expect(category(tester)?.name, 'Other');
    await tap(tester, find.text('Suggested from your title: Dorm & Home'));
    expect(category(tester)?.name, 'Dorm & Home');
  });

  testWidgets('stuck suggestion does not block the form (TC-52-02)', (
    tester,
  ) async {
    repository.isSuggestionStuck = true;
    await openForm(tester);
    await enterTitle(tester, 'Calculus Textbook');
    await tester.pump(const Duration(seconds: 4));
    expect(find.textContaining('Suggested'), findsNothing);
    await choose(tester, 'category', 'Books');
    expect(category(tester)?.name, 'Books');
  });

  testWidgets('optional fields are saved', (tester) async {
    await openForm(tester);
    await tap(tester, type('Wanted'));
    await enterTitle(tester, 'Textbook');
    await choose(tester, 'condition', 'Good');
    await tester.enterText(find.byKey(const Key('course')), 'MATH101');
    await choose(tester, 'faculty', 'Engineering');
    await choose(tester, 'department of Engineering', 'Computer Engineering');
    await tester.enterText(find.byKey(const Key('meetingPlace')), 'a' * 120);
    await tap(tester, find.byType(Switch));
    await tap(tester, type('7 days'));
    await tap(tester, find.text('Publish'));

    final draft = repository.created.single;
    expect(draft.courseName, 'MATH101');
    expect(draft.faculty, 'Engineering');
    expect(draft.department, 'Computer Engineering');
    expect(draft.meetingPlace, hasLength(100)); // TC-30-01
    expect((draft.isUrgent, draft.urgentDays), (true, 7));
  });

  testWidgets('failed save keeps the form', (tester) async {
    repository.isOffline = true;
    await openForm(tester);
    await tap(tester, type('Wanted'));
    await enterTitle(tester, 'Textbook');
    await choose(tester, 'condition', 'Good');
    await tap(tester, find.text('Publish'));
    expect(find.textContaining('Could not save'), findsOneWidget);
    expect(find.text('Textbook'), findsOneWidget);
    repository.isOffline = false;
    await tap(tester, find.text('Publish'));
    expect(find.text('Detail 100'), findsOneWidget);
  });

  testWidgets('edit starts filled and saves changes (TC-22-01)', (
    tester,
  ) async {
    await openForm(tester, id: mySale);
    expect(find.text('Graphing Calculator'), findsOneWidget);
    expect(find.text('350'), findsOneWidget);
    expect(category(tester)?.name, 'Electronics');
    expect(photos(), findsNWidgets(2));

    await enterTitle(tester, 'Graphing Calculator Pro');
    await tap(tester, find.text('Save changes'));
    expect(find.text('Start'), findsOneWidget);
    final ListingDetail(:listing) = await saved(tester, mySale);
    expect(listing.title, 'Graphing Calculator Pro');
    expect(listing.price, 350);
  });

  testWidgets('editing keeps the current urgent end time', (tester) async {
    final until = DateTime.now().add(const Duration(days: 3));
    final before = await saved(tester, myExchange);
    ListingDraft draft({int? days}) => ListingDraft(
      type: before.listing.type,
      title: before.listing.title,
      category: before.category,
      condition: before.condition,
      photos: before.photos,
      isUrgent: true,
      urgentDays: days,
    );
    await tester.runAsync(
      () => repository.updateListing(myExchange, draft(days: 3)),
    );
    final end = (await saved(tester, myExchange)).listing.urgentUntil!;
    expect(end.difference(until).inMinutes, 0);

    await openForm(tester, id: myExchange);
    expect(find.textContaining('The badge ends in about'), findsOneWidget);
    await enterTitle(tester, 'White Lab Coat');
    await tap(tester, find.text('Save changes'));
    final after = (await saved(tester, myExchange)).listing;
    expect(after.title, 'White Lab Coat');
    expect(after.urgentUntil, end);
  });

  testWidgets("someone else's listing cannot be edited", (tester) async {
    await openForm(tester, id: notMine);
    expect(find.textContaining('only edit your own'), findsOneWidget);
    expect(find.text('Save changes'), findsNothing);
  });

  testWidgets('leaving asks only when something was entered', (tester) async {
    await openForm(tester);
    await tap(tester, find.byType(BackButton));
    expect(find.text('Start'), findsOneWidget);

    await openForm(tester);
    await tap(tester, type('Free'));
    await tap(tester, find.byType(BackButton));
    await tap(tester, find.text('Keep editing'));
    expect(find.text('New Listing'), findsOneWidget);
    await tap(tester, find.byType(BackButton));
    await tap(tester, find.text('Discard'));
    expect(find.text('Start'), findsOneWidget);
  });

  testWidgets('typing alone also asks before leaving', (tester) async {
    await openForm(tester);
    await tester.enterText(find.byKey(const Key('description')), 'Clean');
    await tester.pumpAndSettle();
    await tap(tester, find.byType(BackButton));
    expect(find.text('Discard changes?'), findsOneWidget);
  });

  testWidgets('large text does not overflow', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await openForm(tester, id: mySale);
    expect(tester.takeException(), isNull);
  });
}
