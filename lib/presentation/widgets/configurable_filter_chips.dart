import 'package:flutter/material.dart';
import '../../data/models/app_config_model.dart';
import '../../data/models/todo_model.dart';
import '../../core/utils/helpers.dart';

/// Configurable filter chips widget
class ConfigurableFilterChips extends StatelessWidget {
  final FilterOptionsConfig config;
  final TodoFilter currentFilter;
  final ValueChanged<TodoFilter>? onFilterChanged;

  const ConfigurableFilterChips({
    super.key,
    required this.config,
    required this.currentFilter,
    this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    if (!config.visible) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: config.filters.map((filter) {
            final todoFilter = TodoFilterExtension.fromString(filter.id);
            final isSelected = currentFilter == todoFilter;

            return Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                selected: isSelected,
                label: Text(filter.label),
                avatar: Icon(
                  IconUtils.fromString(filter.icon),
                  size: 18,
                ),
                onSelected: (_) => onFilterChanged?.call(todoFilter),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
