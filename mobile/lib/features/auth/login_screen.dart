import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/session/session.dart';
import '../../core/widgets/placeholder_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key, required this.session});

  final Session session;

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: 'Log in',
      requirements: 'FR-04',
      children: [
        FilledButton(
          onPressed: () {
            session.signIn();
            context.go(AppRoutes.home);
          },
          child: const Text('Log In'),
        ),
        // Yalnızca geliştirme sırasında yönetici ekranlarını denemek için.
        if (kDebugMode)
          OutlinedButton(
            onPressed: () {
              session.signIn(asAdmin: true);
              context.go(AppRoutes.home);
            },
            child: const Text('Log in as admin (debug)'),
          ),
        TextButton(
          onPressed: () => context.push(AppRoutes.register),
          child: const Text('Sign up'),
        ),
      ],
    );
  }
}
