import 'package:flutter/material.dart';

class VoiceButton extends StatelessWidget {
  const VoiceButton({
    required this.label,
    required this.semanticLabel,
    required this.onPressed,
    super.key,
  });

  final String label;
  final String semanticLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Semantics(
      button: true,
      label: semanticLabel,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: colorScheme.onPrimary.withOpacity(0.16),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.mic_rounded, size: 24),
        ),
        label: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(label, textAlign: TextAlign.center),
        ),
      ),
    );
  }
}
