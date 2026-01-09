import 'package:flutter/material.dart' hide DateUtils;
import '../../core/utils/helpers.dart';
import '../../data/models/app_config_model.dart';
import '../../data/models/todo_model.dart';

/// Configurable todo item widget with swipe actions
class ConfigurableTodoItem extends StatelessWidget {
  final TodoModel todo;
  final TodoItemConfig config;
  final List<PriorityLevel> priorityLevels;
  final VoidCallback? onTap;
  final VoidCallback? onToggle;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;

  const ConfigurableTodoItem({
    super.key,
    required this.todo,
    required this.config,
    required this.priorityLevels,
    this.onTap,
    this.onToggle,
    this.onDelete,
    this.onEdit,
  });

  Color _getPriorityColor() {
    final priority = priorityLevels.firstWhere(
      (p) => p.id == todo.priority,
      orElse: () => const PriorityLevel(id: 'medium', label: 'Medium', color: '#F59E0B'),
    );
    return ColorUtils.fromHex(priority.color);
  }

  @override
  Widget build(BuildContext context) {
    final priorityColor = _getPriorityColor();
    final isOverdue = todo.dueDate != null && 
        !todo.isCompleted && 
        DateUtils.isOverdue(todo.dueDate);

    Widget content = Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Checkbox
              Transform.scale(
                scale: 1.2,
                child: Checkbox(
                  value: todo.isCompleted,
                  onChanged: (_) => onToggle?.call(),
                  shape: const CircleBorder(),
                ),
              ),
              const SizedBox(width: 8),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      todo.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            decoration: todo.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                            color: todo.isCompleted
                                ? Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.color
                                    ?.withOpacity(0.5)
                                : null,
                          ),
                    ),
                    // Description
                    if (todo.description.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        todo.description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              decoration: todo.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: 8),
                    // Meta info row
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        // Priority badge
                        if (config.showPriority)
                          _MetaBadge(
                            icon: Icons.flag,
                            label: todo.priority.capitalize(),
                            color: priorityColor,
                          ),
                        // Category badge
                        if (config.showCategory)
                          _MetaBadge(
                            icon: _getCategoryIcon(todo.category),
                            label: todo.category.capitalize(),
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        // Due date badge
                        if (config.showDueDate && todo.dueDate != null)
                          _MetaBadge(
                            icon: Icons.calendar_today,
                            label: DateUtils.formatDate(todo.dueDate!),
                            color: isOverdue
                                ? Theme.of(context).colorScheme.error
                                : Theme.of(context).colorScheme.primary,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              // Edit button
              IconButton(
                icon: const Icon(Icons.edit_outlined, size: 20),
                onPressed: onEdit,
              ),
            ],
          ),
        ),
      ),
    );

    // Wrap with dismissible if swipe actions are enabled
    if (config.enableSwipeActions) {
      content = Dismissible(
        key: Key(todo.id),
        background: _buildSwipeBackground(
          context,
          config.swipeActions.leftToRight,
          Alignment.centerLeft,
        ),
        secondaryBackground: _buildSwipeBackground(
          context,
          config.swipeActions.rightToLeft,
          Alignment.centerRight,
        ),
        confirmDismiss: (direction) async {
          if (direction == DismissDirection.startToEnd) {
            // Left to right swipe
            if (config.swipeActions.leftToRight == 'complete') {
              onToggle?.call();
              return false; // Don't dismiss, just toggle
            } else if (config.swipeActions.leftToRight == 'delete') {
              final confirmed = await _showDeleteConfirmation(context);
              if (confirmed) {
                onDelete?.call();
              }
              return false; // We handle deletion manually for undo support
            }
          } else {
            // Right to left swipe
            if (config.swipeActions.rightToLeft == 'complete') {
              onToggle?.call();
              return false; // Don't dismiss, just toggle
            } else if (config.swipeActions.rightToLeft == 'delete') {
              final confirmed = await _showDeleteConfirmation(context);
              if (confirmed) {
                onDelete?.call();
              }
              return false; // We handle deletion manually for undo support
            }
          }
          return false;
        },
        child: content,
      );
    }

    return content;
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'work':
        return Icons.work;
      case 'personal':
        return Icons.person;
      case 'shopping':
        return Icons.shopping_cart;
      case 'health':
        return Icons.favorite;
      default:
        return Icons.label;
    }
  }

  Widget _buildSwipeBackground(
    BuildContext context,
    String action,
    Alignment alignment,
  ) {
    IconData icon;
    Color color;
    String label;

    if (action == 'complete') {
      icon = Icons.check_circle;
      color = Colors.green;
      label = 'Complete';
    } else {
      icon = Icons.delete;
      color = Colors.red;
      label = 'Delete';
    }

    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: alignment == Alignment.centerLeft
            ? [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 8),
                Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ]
            : [
                Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                const SizedBox(width: 8),
                Icon(icon, color: Colors.white),
              ],
      ),
    );
  }

  Future<bool> _showDeleteConfirmation(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete Task'),
            content: Text('Are you sure you want to delete "${todo.title}"?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
                child: const Text('Delete'),
              ),
            ],
          ),
        ) ??
        false;
  }
}

class _MetaBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _MetaBadge({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
