import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/widgets/placeholder_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: 'Create account',
      requirements: 'FR-01, FR-02',
      children: [
        FilledButton(
          onPressed: () => context.push(AppRoutes.verifyEmail),
          child: const Text('Sign Up'),
        ),
      ],
    );
  }
}
