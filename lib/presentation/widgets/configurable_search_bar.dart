import 'package:flutter/material.dart';
import '../../data/models/app_config_model.dart';

/// Configurable search bar widget
class ConfigurableSearchBar extends StatelessWidget {
  final SearchBarConfig config;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onFilterTap;

  const ConfigurableSearchBar({
    super.key,
    required this.config,
    required this.controller,
    this.onChanged,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    if (!config.visible) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: config.placeholder,
          prefixIcon: const Icon(Icons.search),
          suffixIcon: config.showFilterIcon
              ? IconButton(
                  icon: const Icon(Icons.tune),
                  onPressed: onFilterTap,
                )
              : null,
        ),
      ),
    );
  }
}
