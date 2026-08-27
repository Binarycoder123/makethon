import 'package:flutter/material.dart';

class SkillChip extends StatelessWidget {
  const SkillChip({
    required this.label,
    this.selected = false,
    super.key,
  });

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: selected ? const Icon(Icons.check_rounded, size: 18) : null,
      label: Text(label),
      side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
    );
  }
}
