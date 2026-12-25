import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'listing.dart';
import 'listing_photo_view.dart';

/// Detay sayfasının üstündeki, yana kaydırılan fotoğraflar.
class PhotoPager extends StatefulWidget {
  const PhotoPager({super.key, required this.photos});

  /// "Aranıyor" ilanlarında boş olabilir (FR-21).
  final List<ListingPhoto> photos;

  @override
  State<PhotoPager> createState() => _PhotoPagerState();
}

class _PhotoPagerState extends State<PhotoPager> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final photos = widget.photos;
    final count = photos.length;
    return AspectRatio(
      aspectRatio: 4 / 3,
      child: ColoredBox(
        color: AppColors.photoPlaceholder,
        child: count == 0
            ? const Center(
                child: Text(
                  'No photo',
                  style: TextStyle(color: AppColors.textMuted),
                ),
              )
            : Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  PageView.builder(
                    itemCount: count,
                    onPageChanged: (page) => setState(() => _page = page),
                    itemBuilder: (_, index) => Semantics(
                      image: true,
                      label: 'Photo ${index + 1} of $count',
                      child: ListingPhotoView(photos[index]),
                    ),
                  ),
                  if (count > 1)
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: 6,
                        children: [
                          for (var i = 0; i < count; i++)
                            CircleAvatar(
                              radius: 4,
                              backgroundColor: i == _page
                                  ? Colors.black87
                                  : Colors.white,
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
