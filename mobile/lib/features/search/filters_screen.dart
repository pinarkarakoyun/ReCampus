import 'package:flutter/material.dart';

import '../../core/widgets/placeholder_screen.dart';

class FiltersScreen extends StatelessWidget {
  const FiltersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      title: 'Filters',
      requirements: 'FR-24, FR-25, FR-34, FR-35',
    );
  }
}
