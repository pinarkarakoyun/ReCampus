import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/widgets/notification_bell.dart';
import '../../core/widgets/placeholder_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: 'Search',
      requirements: 'FR-24, FR-25',
      actions: const [NotificationBell()],
      children: [
        OutlinedButton(
          onPressed: () => context.push(AppRoutes.filters),
          child: const Text('Filters'),
        ),
        OutlinedButton(
          onPressed: () => context.push(AppRoutes.photoSearch),
          child: const Text('Search by photo'),
        ),
      ],
    );
  }
}
