import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/todo_model.dart';
import '../../../data/repositories/todo_repository.dart';
import 'todo_event.dart';
import 'todo_state.dart';

/// BLoC for managing todo items with event-state pattern
class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository _repository;

  TodoBloc(this._repository) : super(const TodoInitial()) {
    on<LoadTodos>(_onLoadTodos);
    on<AddTodo>(_onAddTodo);
    on<UpdateTodo>(_onUpdateTodo);
    on<DeleteTodo>(_onDeleteTodo);
    on<ToggleTodoStatus>(_onToggleTodoStatus);
    on<FilterTodos>(_onFilterTodos);
    on<SortTodos>(_onSortTodos);
    on<SearchTodos>(_onSearchTodos);
    on<FilterByCategory>(_onFilterByCategory);
    on<ClearCompleted>(_onClearCompleted);
  }

  /// Handle LoadTodos event
  Future<void> _onLoadTodos(LoadTodos event, Emitter<TodoState> emit) async {
    emit(const TodoLoading());
    try {
      final todos = await _repository.getTodos();
      final sortedTodos = _repository.sortTodos(todos, TodoSort.dateDesc);
      emit(TodoLoaded(
        allTodos: sortedTodos,
        filteredTodos: sortedTodos,
      ));
    } catch (e) {
      emit(TodoError(e.toString()));
    }
  }

  /// Handle AddTodo event
  Future<void> _onAddTodo(AddTodo event, Emitter<TodoState> emit) async {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      try {
        final newTodo = await _repository.addTodo(event.todo);
        final updatedTodos = [newTodo, ...currentState.allTodos];
        _emitFilteredState(emit, currentState, updatedTodos);
      } catch (e) {
        emit(TodoError(e.toString()));
        emit(currentState);
      }
    }
  }

  /// Handle UpdateTodo event
  Future<void> _onUpdateTodo(UpdateTodo event, Emitter<TodoState> emit) async {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      try {
        await _repository.updateTodo(event.todo);
        final updatedTodos = currentState.allTodos.map((todo) {
          return todo.id == event.todo.id ? event.todo : todo;
        }).toList();
        _emitFilteredState(emit, currentState, updatedTodos);
      } catch (e) {
        emit(TodoError(e.toString()));
        emit(currentState);
      }
    }
  }

  /// Handle DeleteTodo event
  Future<void> _onDeleteTodo(DeleteTodo event, Emitter<TodoState> emit) async {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      try {
        await _repository.deleteTodo(event.id);
        final updatedTodos =
            currentState.allTodos.where((todo) => todo.id != event.id).toList();
        _emitFilteredState(emit, currentState, updatedTodos);
      } catch (e) {
        emit(TodoError(e.toString()));
        emit(currentState);
      }
    }
  }

  /// Handle ToggleTodoStatus event
  Future<void> _onToggleTodoStatus(
      ToggleTodoStatus event, Emitter<TodoState> emit) async {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      try {
        await _repository.toggleTodoStatus(event.id);
        final updatedTodos = currentState.allTodos.map((todo) {
          if (todo.id == event.id) {
            return todo.copyWith(
              isCompleted: !todo.isCompleted,
              completedAt: !todo.isCompleted ? DateTime.now() : null,
            );
          }
          return todo;
        }).toList();
        _emitFilteredState(emit, currentState, updatedTodos);
      } catch (e) {
        emit(TodoError(e.toString()));
        emit(currentState);
      }
    }
  }

  /// Handle FilterTodos event
  void _onFilterTodos(FilterTodos event, Emitter<TodoState> emit) {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      _emitFilteredState(
        emit,
        currentState.copyWith(currentFilter: event.filter),
        currentState.allTodos,
      );
    }
  }

  /// Handle SortTodos event
  void _onSortTodos(SortTodos event, Emitter<TodoState> emit) {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      _emitFilteredState(
        emit,
        currentState.copyWith(currentSort: event.sort),
        currentState.allTodos,
      );
    }
  }

  /// Handle SearchTodos event
  void _onSearchTodos(SearchTodos event, Emitter<TodoState> emit) {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      _emitFilteredState(
        emit,
        currentState.copyWith(searchQuery: event.query),
        currentState.allTodos,
      );
    }
  }

  /// Handle FilterByCategory event
  void _onFilterByCategory(FilterByCategory event, Emitter<TodoState> emit) {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      _emitFilteredState(
        emit,
        currentState.copyWith(selectedCategory: event.category),
        currentState.allTodos,
      );
    }
  }

  /// Handle ClearCompleted event
  Future<void> _onClearCompleted(
      ClearCompleted event, Emitter<TodoState> emit) async {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      try {
        final completedIds = currentState.allTodos
            .where((t) => t.isCompleted)
            .map((t) => t.id)
            .toList();

        for (final id in completedIds) {
          await _repository.deleteTodo(id);
        }

        final updatedTodos =
            currentState.allTodos.where((t) => !t.isCompleted).toList();
        _emitFilteredState(emit, currentState, updatedTodos);
      } catch (e) {
        emit(TodoError(e.toString()));
        emit(currentState);
      }
    }
  }

  /// Helper method to apply filters and sorting, then emit state
  void _emitFilteredState(
    Emitter<TodoState> emit,
    TodoLoaded currentState,
    List<TodoModel> allTodos,
  ) {
    // Apply filter
    var filteredTodos = _repository.filterTodos(
      allTodos,
      currentState.currentFilter,
      searchQuery: currentState.searchQuery,
      category: currentState.selectedCategory,
    );

    // Apply sort
    filteredTodos = _repository.sortTodos(filteredTodos, currentState.currentSort);

    emit(currentState.copyWith(
      allTodos: allTodos,
      filteredTodos: filteredTodos,
    ));
  }
}
