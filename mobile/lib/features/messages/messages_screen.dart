import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/widgets/placeholder_screen.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: 'Messages',
      requirements: 'FR-06',
      children: [
        OutlinedButton(
          onPressed: () => context.push(AppRoutes.chat('1')),
          child: const Text('Open sample chat'),
        ),
      ],
    );
  }
}
