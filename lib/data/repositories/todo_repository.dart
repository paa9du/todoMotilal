import '../datasources/todo_datasource.dart';
import '../models/todo_model.dart';

/// Repository for handling todo operations
class TodoRepository {
  final TodoDataSource _dataSource;

  TodoRepository(this._dataSource);

  /// Get all todos
  Future<List<TodoModel>> getTodos() async {
    return await _dataSource.getTodos();
  }

  /// Get a single todo by ID
  Future<TodoModel?> getTodoById(String id) async {
    return await _dataSource.getTodoById(id);
  }

  /// Add a new todo
  Future<TodoModel> addTodo(TodoModel todo) async {
    return await _dataSource.addTodo(todo);
  }

  /// Update an existing todo
  Future<TodoModel> updateTodo(TodoModel todo) async {
    return await _dataSource.updateTodo(todo);
  }

  /// Delete a todo
  Future<void> deleteTodo(String id) async {
    await _dataSource.deleteTodo(id);
  }

  /// Toggle todo completion status
  Future<void> toggleTodoStatus(String id) async {
    await _dataSource.toggleTodoStatus(id);
  }

  /// Filter todos based on criteria
  List<TodoModel> filterTodos(
    List<TodoModel> todos,
    TodoFilter filter, {
    String? searchQuery,
    String? category,
  }) {
    var filtered = todos;

    // Apply filter
    switch (filter) {
      case TodoFilter.pending:
        filtered = filtered.where((t) => !t.isCompleted).toList();
        break;
      case TodoFilter.completed:
        filtered = filtered.where((t) => t.isCompleted).toList();
        break;
      case TodoFilter.all:
      default:
        break;
    }

    // Apply search query
    if (searchQuery != null && searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      filtered = filtered.where((t) {
        return t.title.toLowerCase().contains(query) ||
            t.description.toLowerCase().contains(query);
      }).toList();
    }

    // Apply category filter
    if (category != null && category.isNotEmpty && category != 'all') {
      filtered = filtered.where((t) => t.category == category).toList();
    }

    return filtered;
  }

  /// Sort todos based on criteria
  List<TodoModel> sortTodos(List<TodoModel> todos, TodoSort sort) {
    final sorted = List<TodoModel>.from(todos);

    switch (sort) {
      case TodoSort.dateAsc:
        sorted.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        break;
      case TodoSort.dateDesc:
        sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case TodoSort.priority:
        sorted.sort((a, b) {
          final priorityOrder = {'high': 0, 'medium': 1, 'low': 2};
          return (priorityOrder[a.priority] ?? 1)
              .compareTo(priorityOrder[b.priority] ?? 1);
        });
        break;
      case TodoSort.alphabetical:
        sorted.sort(
            (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
        break;
    }

    return sorted;
  }
}
