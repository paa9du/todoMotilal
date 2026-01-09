import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/app_config_model.dart';
import '../../data/models/todo_model.dart';
import '../bloc/config/config_cubit.dart';
import '../bloc/config/config_state.dart';
import '../bloc/theme/theme_cubit.dart';
import '../bloc/theme/theme_state.dart';
import '../bloc/todo/todo_bloc.dart';
import '../bloc/todo/todo_event.dart';
import '../bloc/todo/todo_state.dart';
import '../widgets/configurable_search_bar.dart';
import '../widgets/configurable_filter_chips.dart';
import '../widgets/configurable_todo_item.dart';
import '../widgets/configurable_empty_state.dart';
import '../widgets/todo_form_dialog.dart';
import '../widgets/dynamic/dynamic_component_factory.dart';

/// Main home screen for the Todo app
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Helper method to show snackbar with optional undo action
  void _showSnackBar(
    BuildContext context,
    String message, {
    TodoModel? deletedTodo,
    TodoBloc? todoBloc,
  }) {
    // Clear any existing snackbars
    ScaffoldMessenger.of(context).clearSnackBars();
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
        action: deletedTodo != null && todoBloc != null
            ? SnackBarAction(
                label: 'Undo',
                onPressed: () {
                  // Use the captured bloc reference instead of context.read
                  todoBloc.add(AddTodo(deletedTodo));
                },
              )
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConfigCubit, ConfigState>(
      builder: (context, configState) {
        if (configState is ConfigLoading || configState is ConfigInitial) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (configState is ConfigError) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 64, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Failed to load config: ${configState.message}'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => context.read<ConfigCubit>().loadConfig(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        final config = (configState as ConfigLoaded).config;
        return _buildMainScreen(context, config);
      },
    );
  }

  Widget _buildMainScreen(BuildContext context, AppConfigModel config) {
    return BlocBuilder<TodoBloc, TodoState>(
      builder: (context, todoState) {
        return Scaffold(
          appBar: config.uiComponents.appBar.visible
              ? _buildAppBar(context, config)
              : null,
          body: _buildBody(context, config, todoState),
          floatingActionButton: config.uiComponents.addButton.visible
              ? _buildFAB(context, config)
              : null,
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, AppConfigModel config) {
    final appBarConfig = config.uiComponents.appBar;
    final appBarActions = context
        .read<ConfigCubit>()
        .getDynamicComponentsByType('action_button')
        .where((c) => c.config['position'] == 'appBar')
        .toList();

    return AppBar(
      leading: appBarConfig.showLogo
          ? Container(
              padding: const EdgeInsets.all(8),
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.task_alt,
                  color: Colors.white,
                ),
              ),
            )
          : null,
      title: Text(config.appConfig.appName),
      centerTitle: appBarConfig.centerTitle,
      actions: [
        // Dynamic action buttons from config
        ...appBarActions.map((component) {
          return DynamicComponentFactory.createComponent(
            component,
            onQuickAdd: () => _showQuickAddDialog(context, config),
          );
        }).whereType<Widget>(),
        // Sort button
        if (config.uiComponents.sortOptions.visible)
          PopupMenuButton<TodoSort>(
            icon: const Icon(Icons.sort),
            tooltip: 'Sort',
            onSelected: (sort) {
              context.read<TodoBloc>().add(SortTodos(sort));
            },
            itemBuilder: (context) {
              return config.uiComponents.sortOptions.options.map((option) {
                return PopupMenuItem<TodoSort>(
                  value: TodoSortExtension.fromString(option.id),
                  child: Text(option.label),
                );
              }).toList();
            },
          ),
        // Theme toggle
        BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, themeState) {
            return IconButton(
              icon: Icon(
                themeState.isDarkMode ? Icons.light_mode : Icons.dark_mode,
              ),
              tooltip: 'Toggle Theme',
              onPressed: () => context.read<ThemeCubit>().toggleTheme(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildBody(
    BuildContext context,
    AppConfigModel config,
    TodoState todoState,
  ) {
    if (todoState is TodoLoading || todoState is TodoInitial) {
      return const Center(child: CircularProgressIndicator());
    }

    if (todoState is TodoError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text('Error: ${todoState.message}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.read<TodoBloc>().add(const LoadTodos()),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    final loadedState = todoState as TodoLoaded;
    
    // Capture the bloc reference for use in callbacks
    final todoBloc = context.read<TodoBloc>();

    return RefreshIndicator(
      onRefresh: () async {
        todoBloc.add(const LoadTodos());
      },
      child: CustomScrollView(
        slivers: [
          // Stats Banner (dynamic component)
          SliverToBoxAdapter(
            child: _buildDynamicComponent(
              context,
              config,
              'stats_banner',
              loadedState,
            ),
          ),

          // Search Bar
          SliverToBoxAdapter(
            child: ConfigurableSearchBar(
              config: config.uiComponents.searchBar,
              controller: _searchController,
              onChanged: (query) {
                todoBloc.add(SearchTodos(query));
              },
              onFilterTap: () => _showFilterBottomSheet(context, config, loadedState),
            ),
          ),

          // Category Chips (dynamic component)
          SliverToBoxAdapter(
            child: _buildDynamicComponent(
              context,
              config,
              'category_chips',
              loadedState,
            ),
          ),

          // Filter Chips
          SliverToBoxAdapter(
            child: ConfigurableFilterChips(
              config: config.uiComponents.filterOptions,
              currentFilter: loadedState.currentFilter,
              onFilterChanged: (filter) {
                todoBloc.add(FilterTodos(filter));
              },
            ),
          ),

          // Results info
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${loadedState.filteredTodos.length} tasks',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  if (loadedState.completedCount > 0)
                    TextButton.icon(
                      onPressed: () {
                        todoBloc.add(const ClearCompleted());
                      },
                      icon: const Icon(Icons.cleaning_services, size: 16),
                      label: const Text('Clear completed'),
                      style: TextButton.styleFrom(
                        textStyle: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                ],
              ),
            ),
          ),

          // Todo List or Empty State
          if (loadedState.filteredTodos.isEmpty)
            SliverFillRemaining(
              child: ConfigurableEmptyState(
                config: config.uiComponents.emptyState,
                onAddTap: () => _showAddTodoDialog(context, config),
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final todo = loadedState.filteredTodos[index];
                  return ConfigurableTodoItem(
                    todo: todo,
                    config: config.uiComponents.todoItem,
                    priorityLevels: config.features.priorityLevels,
                    onTap: () => _showEditTodoDialog(context, config, todo),
                    onToggle: () {
                      todoBloc.add(ToggleTodoStatus(todo.id));
                    },
                    onDelete: () {
                      // First delete the todo
                      todoBloc.add(DeleteTodo(todo.id));
                      // Show snackbar with undo option using captured bloc reference
                      _showSnackBar(
                        context,
                        'Deleted "${todo.title}"',
                        deletedTodo: todo,
                        todoBloc: todoBloc,
                      );
                    },
                    onEdit: () => _showEditTodoDialog(context, config, todo),
                  );
                },
                childCount: loadedState.filteredTodos.length,
              ),
            ),

          // Bottom padding
          const SliverToBoxAdapter(
            child: SizedBox(height: 80),
          ),
        ],
      ),
    );
  }

  Widget? _buildDynamicComponent(
    BuildContext context,
    AppConfigModel config,
    String type,
    TodoLoaded todoState,
  ) {
    final components = config.dynamicComponents.where(
      (c) => c.type == type.replaceAll('_', '_') && c.visible,
    );

    if (components.isEmpty) return null;

    final component = components.first;
    final todoBloc = context.read<TodoBloc>();

    return DynamicComponentFactory.createComponent(
      component,
      onQuickAdd: () => _showQuickAddDialog(context, config),
      onCategorySelected: (category) {
        todoBloc.add(
          FilterByCategory(category == 'all' ? null : category),
        );
      },
      selectedCategory: todoState.selectedCategory,
      completedCount: todoState.completedCount,
      pendingCount: todoState.pendingCount,
      totalCount: todoState.totalCount,
    );
  }

  Widget _buildFAB(BuildContext context, AppConfigModel config) {
    final addButtonConfig = config.uiComponents.addButton;

    if (addButtonConfig.style == 'extended') {
      return FloatingActionButton.extended(
        onPressed: () => _showAddTodoDialog(context, config),
        icon: const Icon(Icons.add),
        label: Text(addButtonConfig.label),
      );
    }

    return FloatingActionButton(
      onPressed: () => _showAddTodoDialog(context, config),
      tooltip: addButtonConfig.label,
      child: const Icon(Icons.add),
    );
  }

  void _showAddTodoDialog(BuildContext context, AppConfigModel config) {
    final todoBloc = context.read<TodoBloc>();
    
    showDialog(
      context: context,
      builder: (dialogContext) => TodoFormDialog(
        features: config.features,
        onSave: (todo) {
          todoBloc.add(AddTodo(todo));
          _showSnackBar(context, 'Added "${todo.title}"');
        },
      ),
    );
  }

  void _showEditTodoDialog(
    BuildContext context,
    AppConfigModel config,
    TodoModel todo,
  ) {
    final todoBloc = context.read<TodoBloc>();
    
    showDialog(
      context: context,
      builder: (dialogContext) => TodoFormDialog(
        todo: todo,
        features: config.features,
        onSave: (updatedTodo) {
          todoBloc.add(UpdateTodo(updatedTodo));
          _showSnackBar(context, 'Updated "${updatedTodo.title}"');
        },
      ),
    );
  }

  void _showQuickAddDialog(BuildContext context, AppConfigModel config) {
    final controller = TextEditingController();
    final todoBloc = context.read<TodoBloc>();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Quick Add'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Enter task title',
          ),
          onSubmitted: (value) {
            if (value.trim().isNotEmpty) {
              final todo = TodoModel(
                id: '',
                title: value.trim(),
                createdAt: DateTime.now(),
              );
              todoBloc.add(AddTodo(todo));
              Navigator.of(dialogContext).pop();
              _showSnackBar(context, 'Added "${todo.title}"');
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final value = controller.text.trim();
              if (value.isNotEmpty) {
                final todo = TodoModel(
                  id: '',
                  title: value,
                  createdAt: DateTime.now(),
                );
                todoBloc.add(AddTodo(todo));
                Navigator.of(dialogContext).pop();
                _showSnackBar(context, 'Added "${todo.title}"');
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet(
    BuildContext context,
    AppConfigModel config,
    TodoLoaded todoState,
  ) {
    final todoBloc = context.read<TodoBloc>();
    
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filter & Sort',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 16),
            Text(
              'Status',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: config.uiComponents.filterOptions.filters.map((filter) {
                final todoFilter = TodoFilterExtension.fromString(filter.id);
                return FilterChip(
                  label: Text(filter.label),
                  selected: todoState.currentFilter == todoFilter,
                  onSelected: (_) {
                    todoBloc.add(FilterTodos(todoFilter));
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text(
              'Sort By',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: config.uiComponents.sortOptions.options.map((option) {
                final todoSort = TodoSortExtension.fromString(option.id);
                return FilterChip(
                  label: Text(option.label),
                  selected: todoState.currentSort == todoSort,
                  onSelected: (_) {
                    todoBloc.add(SortTodos(todoSort));
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(sheetContext).pop(),
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
