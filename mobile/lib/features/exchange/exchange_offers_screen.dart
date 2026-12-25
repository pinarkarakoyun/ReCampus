import 'package:flutter/material.dart';

import '../../core/widgets/notification_bell.dart';
import '../../core/widgets/placeholder_screen.dart';

class ExchangeOffersScreen extends StatelessWidget {
  const ExchangeOffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      title: 'Exchange offers',
      requirements: 'FR-28',
      actions: [NotificationBell()],
    );
  }
}
