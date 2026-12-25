import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'listing.dart';
import 'listing_repository.dart';

/// Fotoğrafın üstündeki kalp (FR-26).
class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.isFavorite,
    required this.onPressed,
  });

  final bool isFavorite;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
      style: IconButton.styleFrom(backgroundColor: Colors.white),
      iconSize: 20,
      onPressed: onPressed,
      icon: isFavorite
          ? const Icon(Icons.favorite, color: AppColors.urgent)
          : const Icon(Icons.favorite_border),
    );
  }
}

/// Kalbi hemen değiştirir; kayıt başarısız olursa geri alıp mesaj gösterir.
/// [show] ekrandaki kalbi verilen duruma getirir.
Future<void> toggleFavorite(
  BuildContext context, {
  required ListingRepository repository,
  required Listing listing,
  required void Function(bool isFavorite) show,
}) async {
  final isFavorite = !listing.isFavorite;
  show(isFavorite);
  try {
    await repository.setFavorite(listing.id, isFavorite);
  } on Exception {
    if (!context.mounted) return;
    show(!isFavorite);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Could not update favorites. Check your connection and try again.',
        ),
      ),
    );
  }
}
