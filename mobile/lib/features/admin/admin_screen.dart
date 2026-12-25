import 'package:flutter/material.dart';

import '../../core/widgets/placeholder_screen.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      title: 'Admin panel',
      requirements: 'FR-32, FR-33',
    );
  }
}
