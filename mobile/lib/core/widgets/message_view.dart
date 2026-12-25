import 'package:flutter/material.dart';

/// Hata ve boş durumlar: ne olduğunu ve ne yapılacağını söyler (NFR-10).
class MessageView extends StatelessWidget {
  const MessageView({
    super.key,
    required this.text,
    required this.buttonLabel,
    required this.onPressed,
  });

  final String text;
  final String buttonLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          spacing: 16,
          children: [
            Text(text, textAlign: TextAlign.center),
            OutlinedButton(onPressed: onPressed, child: Text(buttonLabel)),
          ],
        ),
      ),
    );
  }
}
