import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'listing.dart';

/// Ana sayfa, arama ve benzer ilanlarda kullanılan ilan kartı (Şekil 5.1).
class ListingCard extends StatelessWidget {
  const ListingCard({
    super.key,
    required this.listing,
    required this.onTap,
    required this.onFavorite,
  });

  final Listing listing;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    final priceLabel = listing.priceLabel;
    return Card.outlined(
      margin: EdgeInsets.zero,
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: AppColors.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                // TODO(Pınar): API bağlanınca kapak fotoğrafı gösterilecek.
                const AspectRatio(
                  aspectRatio: 4 / 3,
                  child: ColoredBox(
                    color: AppColors.photoPlaceholder,
                    child: Icon(
                      Icons.image_outlined,
                      size: 32,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
                if (!listing.isMine)
                  Positioned(
                    top: 4,
                    right: 4,
                    child: IconButton(
                      tooltip: listing.isFavorite
                          ? 'Remove from favorites'
                          : 'Add to favorites',
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white,
                      ),
                      iconSize: 20,
                      onPressed: onFavorite,
                      icon: listing.isFavorite
                          ? const Icon(Icons.favorite, color: AppColors.urgent)
                          : const Icon(Icons.favorite_border),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Wrap(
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
                    ],
                  ),
                  Text(
                    listing.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  if (priceLabel != null)
                    Text(
                      priceLabel,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  Text(
                    listing.university.name,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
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
