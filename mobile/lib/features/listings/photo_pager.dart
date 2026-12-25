import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

/// Detay sayfasının üstündeki, yana kaydırılan fotoğraflar.
class PhotoPager extends StatefulWidget {
  const PhotoPager({super.key, required this.photoCount});

  /// "Aranıyor" ilanlarında 0 olabilir (FR-21).
  final int photoCount;

  @override
  State<PhotoPager> createState() => _PhotoPagerState();
}

class _PhotoPagerState extends State<PhotoPager> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    final count = widget.photoCount;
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
                    // TODO(Pınar): API bağlanınca gerçek fotoğraf gösterilecek.
                    itemBuilder: (_, index) => Center(
                      child: Text(
                        'Photo ${index + 1} / $count',
                        style: const TextStyle(color: AppColors.textMuted),
                      ),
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
