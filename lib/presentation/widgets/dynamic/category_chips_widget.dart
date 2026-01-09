import 'package:flutter/material.dart';
import '../../../core/utils/helpers.dart';

/// Category chips widget for filtering by category
class CategoryChipsWidget extends StatelessWidget {
  final Map<String, dynamic> config;
  final String? selectedCategory;
  final Function(String)? onCategorySelected;

  const CategoryChipsWidget({
    super.key,
    required this.config,
    this.selectedCategory,
    this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    final categories = (config['categories'] as List<dynamic>?)
            ?.map((e) => e as Map<String, dynamic>)
            .toList() ??
        [];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Categories',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                // All category chip
                _CategoryChip(
                  id: 'all',
                  label: 'All',
                  color: Theme.of(context).colorScheme.primary,
                  isSelected: selectedCategory == null || selectedCategory == 'all',
                  onTap: () => onCategorySelected?.call('all'),
                ),
                const SizedBox(width: 8),
                // Dynamic category chips
                ...categories.map((category) {
                  final id = category['id'] as String? ?? '';
                  final label = category['label'] as String? ?? '';
                  final colorHex = category['color'] as String? ?? '#808080';
                  final color = ColorUtils.fromHex(colorHex);

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: _CategoryChip(
                      id: id,
                      label: label,
                      color: color,
                      isSelected: selectedCategory == id,
                      onTap: () => onCategorySelected?.call(id),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String id;
  final String label;
  final Color color;
  final bool isSelected;
  final VoidCallback? onTap;

  const _CategoryChip({
    required this.id,
    required this.label,
    required this.color,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? color : color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: color,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white : color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : color,
                  fontWeight: FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
