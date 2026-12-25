import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:recampus/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

Finder appBarTitle(String text) =>
    find.descendant(of: find.byType(AppBar), matching: find.text(text));

Future<void> tapAndSettle(WidgetTester tester, Finder finder) async {
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> logIn(WidgetTester tester, {bool asAdmin = false}) async {
  await tester.pumpWidget(const RecampusApp());
  await tester.pumpAndSettle();
  await tapAndSettle(
    tester,
    find.text(asAdmin ? 'Log in as admin (debug)' : 'Log In'),
  );
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('sign up leads through verification to home', (tester) async {
    await tester.pumpWidget(const RecampusApp());
    await tester.pumpAndSettle();
    await tapAndSettle(tester, find.text('Sign up'));
    await tapAndSettle(tester, find.text('Sign Up'));
    await tapAndSettle(tester, find.text('Verify'));
    expect(appBarTitle('RECAMPUS'), findsOneWidget);
  });

  testWidgets('bottom bar opens each tab', (tester) async {
    await logIn(tester);
    for (final tab in ['Search', 'Messages', 'Profile']) {
      await tapAndSettle(tester, find.text(tab).last);
      expect(appBarTitle(tab), findsOneWidget);
    }
    await tapAndSettle(tester, find.text('Home'));
    expect(appBarTitle('RECAMPUS'), findsOneWidget);
  });

  testWidgets('+ opens the form without the bottom bar', (tester) async {
    await logIn(tester);
    await tapAndSettle(tester, find.byTooltip('Create listing'));
    expect(appBarTitle('New Listing'), findsOneWidget);
    expect(find.text('Home'), findsNothing);

    await tapAndSettle(tester, find.byType(BackButton));
    expect(appBarTitle('RECAMPUS'), findsOneWidget);
  });

  testWidgets('a tab keeps its place when switching away', (tester) async {
    await logIn(tester);
    await tapAndSettle(tester, find.text('Profile'));
    await tapAndSettle(tester, find.text('My listings'));
    await tapAndSettle(tester, find.text('Home'));
    await tapAndSettle(tester, find.text('Profile'));
    expect(appBarTitle('My listings'), findsOneWidget);
  });

  testWidgets('listing detail leads to offer and chat', (tester) async {
    // Liste tembel yüklenir; tüm kartlar oluşsun diye uzun bir ekran.
    tester.view.physicalSize = const Size(360, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await logIn(tester);
    await tapAndSettle(tester, find.text('Mini Fridge'));
    for (final (button, title) in [
      ('Offer Exchange', 'Offer an exchange'),
      ('Message Seller', 'Chat'),
    ]) {
      await tapAndSettle(tester, find.text(button));
      expect(appBarTitle(title), findsOneWidget);
      await tapAndSettle(tester, find.byType(BackButton));
      expect(appBarTitle('Listing'), findsOneWidget);
    }
  });

  testWidgets('only admins see the admin panel button', (tester) async {
    await logIn(tester);
    await tapAndSettle(tester, find.text('Profile'));
    expect(find.text('Admin panel'), findsNothing);

    await tapAndSettle(tester, find.text('Log out'));
    await tapAndSettle(tester, find.text('Log in as admin (debug)'));
    await tapAndSettle(tester, find.text('Profile').last);
    await tapAndSettle(tester, find.text('Admin panel'));
    expect(appBarTitle('Admin panel'), findsOneWidget);
  });
}
