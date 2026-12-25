import 'package:flutter/material.dart';

import '../../core/widgets/placeholder_screen.dart';

class PhotoSearchScreen extends StatelessWidget {
  const PhotoSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      title: 'Search by photo',
      requirements: 'FR-53',
    );
  }
}
