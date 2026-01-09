import 'package:flutter/material.dart' hide DateUtils;
import '../../data/models/app_config_model.dart';
import '../../data/models/todo_model.dart';
import '../../core/utils/helpers.dart';

/// Dialog for adding/editing todo items
class TodoFormDialog extends StatefulWidget {
  final TodoModel? todo;
  final FeaturesModel features;
  final Function(TodoModel) onSave;

  const TodoFormDialog({
    super.key,
    this.todo,
    required this.features,
    required this.onSave,
  });

  @override
  State<TodoFormDialog> createState() => _TodoFormDialogState();
}

class _TodoFormDialogState extends State<TodoFormDialog> {
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late String _selectedPriority;
  late String _selectedCategory;
  DateTime? _selectedDueDate;

  bool get isEditing => widget.todo != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.todo?.title ?? '');
    _descriptionController = TextEditingController(text: widget.todo?.description ?? '');
    _selectedPriority = widget.todo?.priority ?? 'medium';
    _selectedCategory = widget.todo?.category ?? 'personal';
    _selectedDueDate = widget.todo?.dueDate;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 500),
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isEditing ? 'Edit Task' : 'New Task',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Title field
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Task Title',
                  hintText: 'Enter task title',
                  prefixIcon: Icon(Icons.title),
                ),
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 16),

              // Description field
              TextField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  hintText: 'Enter task description (optional)',
                  prefixIcon: Icon(Icons.description),
                ),
                maxLines: 3,
                textCapitalization: TextCapitalization.sentences,
              ),
              const SizedBox(height: 16),

              // Priority selector
              if (widget.features.allowPriorityLevels) ...[
                Text(
                  'Priority',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: widget.features.priorityLevels.map((priority) {
                    final isSelected = _selectedPriority == priority.id;
                    final color = ColorUtils.fromHex(priority.color);

                    return ChoiceChip(
                      label: Text(priority.label),
                      selected: isSelected,
                      selectedColor: color.withOpacity(0.3),
                      avatar: Icon(
                        Icons.flag,
                        size: 18,
                        color: isSelected ? color : null,
                      ),
                      onSelected: (_) {
                        setState(() => _selectedPriority = priority.id);
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
              ],

              // Category selector
              Text(
                'Category',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  _buildCategoryChip('work', 'Work', Icons.work, Colors.blue),
                  _buildCategoryChip('personal', 'Personal', Icons.person, Colors.green),
                  _buildCategoryChip('shopping', 'Shopping', Icons.shopping_cart, Colors.orange),
                  _buildCategoryChip('health', 'Health', Icons.favorite, Colors.red),
                ],
              ),
              const SizedBox(height: 16),

              // Due date selector
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_today),
                title: const Text('Due Date'),
                subtitle: Text(
                  _selectedDueDate != null
                      ? DateUtils.formatDate(_selectedDueDate!)
                      : 'No due date',
                ),
                trailing: _selectedDueDate != null
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => setState(() => _selectedDueDate = null),
                      )
                    : null,
                onTap: _selectDueDate,
              ),
              const SizedBox(height: 24),

              // Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: _saveTask,
                    child: Text(isEditing ? 'Update' : 'Add Task'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String id, String label, IconData icon, Color color) {
    final isSelected = _selectedCategory == id;

    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      selectedColor: color.withOpacity(0.3),
      avatar: Icon(
        icon,
        size: 18,
        color: isSelected ? color : null,
      ),
      onSelected: (_) {
        setState(() => _selectedCategory = id);
      },
    );
  }

  Future<void> _selectDueDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDueDate ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
    );

    if (date != null) {
      setState(() => _selectedDueDate = date);
    }
  }

  void _saveTask() {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a task title')),
      );
      return;
    }

    final todo = TodoModel(
      id: widget.todo?.id ?? '',
      title: title,
      description: _descriptionController.text.trim(),
      priority: _selectedPriority,
      category: _selectedCategory,
      dueDate: _selectedDueDate,
      isCompleted: widget.todo?.isCompleted ?? false,
      createdAt: widget.todo?.createdAt ?? DateTime.now(),
      completedAt: widget.todo?.completedAt,
    );

    widget.onSave(todo);
    Navigator.of(context).pop();
  }
}
