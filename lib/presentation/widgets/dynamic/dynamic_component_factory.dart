import 'package:flutter/material.dart';
import '../../../data/models/app_config_model.dart';
import 'stats_banner_widget.dart';
import 'category_chips_widget.dart';
import 'action_button_widget.dart';

/// Factory for creating dynamic UI components based on config
class DynamicComponentFactory {
  /// Create a widget from dynamic component config
  static Widget? createComponent(
    DynamicComponentModel component, {
    VoidCallback? onQuickAdd,
    Function(String)? onCategorySelected,
    String? selectedCategory,
    int completedCount = 0,
    int pendingCount = 0,
    int totalCount = 0,
  }) {
    if (!component.visible) return null;

    switch (component.type) {
      case 'action_button':
        return DynamicActionButton(
          config: component.config,
          onPressed: onQuickAdd,
        );

      case 'info_banner':
        return StatsBannerWidget(
          config: component.config,
          completedCount: completedCount,
          pendingCount: pendingCount,
          totalCount: totalCount,
        );

      case 'chip_group':
        return CategoryChipsWidget(
          config: component.config,
          selectedCategory: selectedCategory,
          onCategorySelected: onCategorySelected,
        );

      default:
        return null;
    }
  }

  /// Create all visible components of a specific position
  static List<Widget> createComponentsForPosition(
    List<DynamicComponentModel> components,
    String position, {
    VoidCallback? onQuickAdd,
    Function(String)? onCategorySelected,
    String? selectedCategory,
    int completedCount = 0,
    int pendingCount = 0,
    int totalCount = 0,
  }) {
    return components
        .where((c) =>
            c.visible &&
            c.config['position'] == position)
        .map((c) => createComponent(
              c,
              onQuickAdd: onQuickAdd,
              onCategorySelected: onCategorySelected,
              selectedCategory: selectedCategory,
              completedCount: completedCount,
              pendingCount: pendingCount,
              totalCount: totalCount,
            ))
        .whereType<Widget>()
        .toList();
  }
}
