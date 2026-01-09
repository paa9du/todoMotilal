import 'package:equatable/equatable.dart';
import '../../../data/models/todo_model.dart';

/// Base class for all Todo states
abstract class TodoState extends Equatable {
  const TodoState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class TodoInitial extends TodoState {
  const TodoInitial();
}

/// Loading todos
class TodoLoading extends TodoState {
  const TodoLoading();
}

/// Todos loaded successfully
class TodoLoaded extends TodoState {
  final List<TodoModel> allTodos;
  final List<TodoModel> filteredTodos;
  final TodoFilter currentFilter;
  final TodoSort currentSort;
  final String searchQuery;
  final String? selectedCategory;

  const TodoLoaded({
    required this.allTodos,
    required this.filteredTodos,
    this.currentFilter = TodoFilter.all,
    this.currentSort = TodoSort.dateDesc,
    this.searchQuery = '',
    this.selectedCategory,
  });

  /// Get count of completed todos
  int get completedCount => allTodos.where((t) => t.isCompleted).length;

  /// Get count of pending todos
  int get pendingCount => allTodos.where((t) => !t.isCompleted).length;

  /// Get total count
  int get totalCount => allTodos.length;

  /// Get completion percentage
  double get completionPercentage {
    if (totalCount == 0) return 0;
    return completedCount / totalCount;
  }

  /// Get todos by category
  Map<String, int> get todosByCategory {
    final Map<String, int> categoryCount = {};
    for (final todo in allTodos) {
      categoryCount[todo.category] = (categoryCount[todo.category] ?? 0) + 1;
    }
    return categoryCount;
  }

  TodoLoaded copyWith({
    List<TodoModel>? allTodos,
    List<TodoModel>? filteredTodos,
    TodoFilter? currentFilter,
    TodoSort? currentSort,
    String? searchQuery,
    String? selectedCategory,
  }) {
    return TodoLoaded(
      allTodos: allTodos ?? this.allTodos,
      filteredTodos: filteredTodos ?? this.filteredTodos,
      currentFilter: currentFilter ?? this.currentFilter,
      currentSort: currentSort ?? this.currentSort,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }

  @override
  List<Object?> get props => [
        allTodos,
        filteredTodos,
        currentFilter,
        currentSort,
        searchQuery,
        selectedCategory,
      ];
}

/// Error state
class TodoError extends TodoState {
  final String message;

  const TodoError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Todo operation in progress
class TodoOperationInProgress extends TodoState {
  final String operationType;

  const TodoOperationInProgress(this.operationType);

  @override
  List<Object?> get props => [operationType];
}
