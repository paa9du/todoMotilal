import 'package:flutter/material.dart';
import '../../../core/utils/helpers.dart';

/// Dynamic action button widget
class DynamicActionButton extends StatelessWidget {
  final Map<String, dynamic> config;
  final VoidCallback? onPressed;

  const DynamicActionButton({
    super.key,
    required this.config,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final label = config['label'] as String? ?? 'Action';
    final iconName = config['icon'] as String? ?? 'add';
    final icon = IconUtils.fromString(iconName);

    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon),
      tooltip: label,
      style: IconButton.styleFrom(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
      ),
    );
  }
}
