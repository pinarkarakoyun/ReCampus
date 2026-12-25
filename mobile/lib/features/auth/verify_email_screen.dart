import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/session/session.dart';
import '../../core/widgets/placeholder_screen.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key, required this.session});

  final Session session;

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: 'Verify email',
      requirements: 'FR-03',
      children: [
        FilledButton(
          onPressed: () {
            session.signIn();
            context.go(AppRoutes.home);
          },
          child: const Text('Verify'),
        ),
      ],
    );
  }
}
