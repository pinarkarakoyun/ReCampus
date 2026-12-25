import 'package:flutter/material.dart';

import '../../core/widgets/placeholder_screen.dart';

class OfferExchangeScreen extends StatelessWidget {
  const OfferExchangeScreen({super.key, required this.listingId});

  final String listingId;

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      title: 'Offer an exchange',
      requirements: 'FR-27',
    );
  }
}
