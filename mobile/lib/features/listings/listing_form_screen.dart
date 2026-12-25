import 'package:flutter/material.dart';

import '../../core/widgets/placeholder_screen.dart';

/// İlan oluşturma ve düzenleme aynı formdur (Şekil 5.2).
/// [listingId] boşsa yeni ilan, doluysa düzenleme.
class ListingFormScreen extends StatelessWidget {
  const ListingFormScreen({super.key, this.listingId});

  final String? listingId;

  @override
  Widget build(BuildContext context) {
    return PlaceholderScreen(
      title: listingId == null ? 'New Listing' : 'Edit Listing',
      requirements: 'FR-20, FR-21, FR-22, FR-25, FR-30, FR-35, FR-52',
    );
  }
}
