import 'package:flutter/material.dart';

import '../../core/widgets/notification_bell.dart';
import '../../core/widgets/placeholder_screen.dart';

class MyListingsScreen extends StatelessWidget {
  const MyListingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      title: 'My listings',
      requirements: 'FR-22, FR-29',
      actions: [NotificationBell()],
    );
  }
}
