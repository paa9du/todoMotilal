import 'package:equatable/equatable.dart';
import '../../../data/models/todo_model.dart';

/// Base class for all Todo events
abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

/// Load all todos
class LoadTodos extends TodoEvent {
  const LoadTodos();
}

/// Add a new todo
class AddTodo extends TodoEvent {
  final TodoModel todo;

  const AddTodo(this.todo);

  @override
  List<Object?> get props => [todo];
}

/// Update an existing todo
class UpdateTodo extends TodoEvent {
  final TodoModel todo;

  const UpdateTodo(this.todo);

  @override
  List<Object?> get props => [todo];
}

/// Delete a todo
class DeleteTodo extends TodoEvent {
  final String id;

  const DeleteTodo(this.id);

  @override
  List<Object?> get props => [id];
}

/// Toggle todo completion status
class ToggleTodoStatus extends TodoEvent {
  final String id;

  const ToggleTodoStatus(this.id);

  @override
  List<Object?> get props => [id];
}

/// Apply filter to todos
class FilterTodos extends TodoEvent {
  final TodoFilter filter;

  const FilterTodos(this.filter);

  @override
  List<Object?> get props => [filter];
}

/// Apply sort to todos
class SortTodos extends TodoEvent {
  final TodoSort sort;

  const SortTodos(this.sort);

  @override
  List<Object?> get props => [sort];
}

/// Search todos
class SearchTodos extends TodoEvent {
  final String query;

  const SearchTodos(this.query);

  @override
  List<Object?> get props => [query];
}

/// Filter by category
class FilterByCategory extends TodoEvent {
  final String? category;

  const FilterByCategory(this.category);

  @override
  List<Object?> get props => [category];
}

/// Clear all completed todos
class ClearCompleted extends TodoEvent {
  const ClearCompleted();
}
