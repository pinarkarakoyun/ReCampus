import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'listing.dart';

/// Fotoğrafı bulunduğu alanı dolduracak şekilde gösterir; fotoğraf yoksa gri
/// kutu ve ikon.
class ListingPhotoView extends StatelessWidget {
  const ListingPhotoView(this.photo, {super.key});

  final ListingPhoto? photo;

  @override
  Widget build(BuildContext context) {
    final bytes = photo?.bytes;
    return ColoredBox(
      color: AppColors.photoPlaceholder,
      child: bytes == null
          ? const Center(
              child: Icon(
                Icons.image_outlined,
                size: 32,
                color: AppColors.textMuted,
              ),
            )
          : Image.memory(
              bytes,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              gaplessPlayback: true,
            ),
    );
  }
}
