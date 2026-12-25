import 'package:flutter/material.dart';

import '../../core/widgets/placeholder_screen.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key, required this.chatId});

  final String chatId;

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(title: 'Chat', requirements: 'FR-06');
  }
}
