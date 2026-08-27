import 'package:flutter/material.dart';

class QuickReplyChip extends StatelessWidget {
  const QuickReplyChip({
    required this.label,
    required this.onSelected,
    super.key,
  });

  final String label;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: ActionChip(
        avatar: const Icon(Icons.touch_app_rounded, size: 18),
        label: Text(label),
        onPressed: onSelected,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      ),
    );
  }
}
