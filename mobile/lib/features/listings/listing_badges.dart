import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'listing.dart';

/// İlan türü ve varsa acil rozeti (FR-35). Kartta ve detayda aynıdır.
class ListingBadges extends StatelessWidget {
  const ListingBadges({
    super.key,
    required this.listing,
    this.showStatus = false,
  });

  final Listing listing;
  final bool showStatus;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 4,
      runSpacing: 4,
      children: [
        _Badge(
          listing.type.label,
          color: AppColors.primary,
          background: AppColors.primaryLight,
        ),
        if (listing.isUrgent)
          _Badge(
            'Urgent ${listing.type.label}',
            color: AppColors.urgent,
            background: AppColors.urgentLight,
          ),
        if (showStatus)
          _Badge(
            'Status: ${listing.status.label}',
            color: Colors.black87,
            background: AppColors.fieldBackground,
          ),
      ],
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(this.label, {required this.color, required this.background});

  final String label;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
