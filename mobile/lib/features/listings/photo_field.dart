import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import 'listing.dart';
import 'listing_photo_view.dart';
import 'photo_picker.dart';

/// Formdaki fotoğraf alanı: ekleme, silme, kapak etiketi (FR-21).
class PhotoField extends FormField<List<ListingPhoto>> {
  PhotoField({
    super.key,
    required List<ListingPhoto> photos,
    required PhotoPicker picker,
    required ValueChanged<List<ListingPhoto>> onChanged,
    super.validator,
  }) : super(
         initialValue: photos,
         builder: (field) => _PhotoStrip(
           photos: field.value!,
           picker: picker,
           errorText: field.errorText,
           onChanged: (photos) {
             field.didChange(photos);
             onChanged(photos);
           },
         ),
       );
}

class _PhotoStrip extends StatefulWidget {
  const _PhotoStrip({
    required this.photos,
    required this.picker,
    required this.errorText,
    required this.onChanged,
  });

  final List<ListingPhoto> photos;
  final PhotoPicker picker;
  final String? errorText;
  final ValueChanged<List<ListingPhoto>> onChanged;

  @override
  State<_PhotoStrip> createState() => _PhotoStripState();
}

class _PhotoStripState extends State<_PhotoStrip> {
  static const _tileSize = 88.0;

  bool _isPicking = false;

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _add() async {
    final limit = maxPhotoCount - widget.photos.length;
    if (limit <= 0) return _showMessage(tooManyPhotosMessage);

    final fromCamera = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Take a photo'),
              onTap: () => Navigator.pop(context, true),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choose from gallery'),
              onTap: () => Navigator.pop(context, false),
            ),
          ],
        ),
      ),
    );
    if (fromCamera == null || !mounted) return;

    setState(() => _isPicking = true);
    try {
      final picked = await widget.picker.pick(
        fromCamera: fromCamera,
        limit: limit,
      );
      if (!mounted) return;
      if (picked.photos.isNotEmpty) {
        widget.onChanged([
          ...widget.photos,
          for (final bytes in picked.photos) ListingPhoto(bytes),
        ]);
      }
      if (picked.problems.isNotEmpty) _showMessage(picked.problems.join('\n'));
    } on Exception {
      if (!mounted) return;
      _showMessage(
        fromCamera
            ? 'Could not open the camera. Allow camera access in Settings '
                  'or choose from the gallery.'
            : 'Could not open your photos. Allow photo access in Settings '
                  'and try again.',
      );
    } finally {
      if (mounted) setState(() => _isPicking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final errorText = widget.errorText;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 8,
            children: [
              _buildAddTile(hasError: errorText != null),
              for (final (index, photo) in widget.photos.indexed)
                _buildPhotoTile(index, photo),
            ],
          ),
        ),
        if (errorText != null)
          Text(
            errorText,
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.error,
            ),
          ),
      ],
    );
  }

  Widget _buildAddTile({required bool hasError}) {
    return Semantics(
      button: true,
      label: 'Add photo',
      excludeSemantics: true,
      child: Material(
        color: AppColors.primaryLight,
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: hasError ? AppColors.urgent : AppColors.primary,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: _isPicking ? null : _add,
          child: SizedBox.square(
            dimension: _tileSize,
            child: Center(
              child: _isPicking
                  ? const SizedBox.square(
                      dimension: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(
                      Icons.add_a_photo_outlined,
                      color: AppColors.primary,
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhotoTile(int index, ListingPhoto photo) {
    return SizedBox.square(
      dimension: _tileSize,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            ListingPhotoView(photo),
            if (index == 0)
              const Align(
                alignment: Alignment.bottomLeft,
                child: ColoredBox(
                  color: Colors.black87,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    child: Text(
                      'Cover',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
                ),
              ),
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                tooltip: 'Remove photo ${index + 1}',
                iconSize: 16,
                visualDensity: VisualDensity.compact,
                style: IconButton.styleFrom(backgroundColor: Colors.white),
                onPressed: () => widget.onChanged([
                  for (final (i, p) in widget.photos.indexed)
                    if (i != index) p,
                ]),
                icon: const Icon(Icons.close),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
