import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/widgets/notification_bell.dart';
import '../../core/widgets/placeholder_screen.dart';

class ListingDetailScreen extends StatelessWidget {
  const ListingDetailScreen({super.key, required this.listingId});

  final String listingId;

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: 'Listing',
      requirements: 'FR-22, FR-23, FR-26, FR-29, FR-50',
      actions: const [NotificationBell()],
      children: [
        OutlinedButton(
          onPressed: () => context.push(AppRoutes.offerExchange(listingId)),
          child: const Text('Offer Exchange'),
        ),
        OutlinedButton(
          onPressed: () => context.push(AppRoutes.chat('1')),
          child: const Text('Message Seller'),
        ),
        OutlinedButton(
          onPressed: () => context.push(AppRoutes.editListing(listingId)),
          child: const Text('Edit'),
        ),
      ],
    );
  }
}
