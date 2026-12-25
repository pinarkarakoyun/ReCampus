import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/widgets/notification_bell.dart';
import '../../core/widgets/placeholder_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: 'RECAMPUS',
      requirements: 'FR-23, FR-34, FR-35',
      actions: const [NotificationBell()],
      children: [
        OutlinedButton(
          onPressed: () => context.push(AppRoutes.listing('1')),
          child: const Text('Open sample listing'),
        ),
      ],
    );
  }
}
