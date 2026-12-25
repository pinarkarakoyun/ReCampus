import 'package:flutter_test/flutter_test.dart';
import 'package:recampus/core/router/app_routes.dart';
import 'package:recampus/core/router/auth_redirect.dart';

void main() {
  String? go(String location, {bool loggedIn = false, bool admin = false}) =>
      authRedirect(isLoggedIn: loggedIn, isAdmin: admin, location: location);

  group('authRedirect', () {
    test('guests can open only the auth screens', () {
      expect(go(AppRoutes.login), isNull);
      expect(go(AppRoutes.register), isNull);
      expect(go(AppRoutes.verifyEmail), isNull);
      expect(go(AppRoutes.home), AppRoutes.login);
      expect(go(AppRoutes.listing('1')), AppRoutes.login);
      expect(go(AppRoutes.admin), AppRoutes.login);
    });

    test('logged-in users skip login and register', () {
      expect(go(AppRoutes.login, loggedIn: true), AppRoutes.home);
      expect(go(AppRoutes.register, loggedIn: true), AppRoutes.home);
      expect(go(AppRoutes.profile, loggedIn: true), isNull);
    });

    test('only admins can open the admin panel', () {
      expect(go(AppRoutes.admin, loggedIn: true), AppRoutes.home);
      expect(go(AppRoutes.admin, loggedIn: true, admin: true), isNull);
    });
  });
}
