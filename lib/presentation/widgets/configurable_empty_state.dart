import 'package:flutter/material.dart';
import '../../data/models/app_config_model.dart';

/// Empty state widget
class ConfigurableEmptyState extends StatelessWidget {
  final EmptyStateConfig config;
  final VoidCallback? onAddTap;

  const ConfigurableEmptyState({
    super.key,
    required this.config,
    this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    if (!config.visible) return const SizedBox.shrink();

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (config.showIllustration) ...[
              Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.task_alt,
                  size: 80,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 24),
            ],
            Text(
              config.title,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              config.subtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).textTheme.bodySmall?.color,
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onAddTap,
              icon: const Icon(Icons.add),
              label: const Text('Add Your First Task'),
            ),
          ],
        ),
      ),
    );
  }
}
