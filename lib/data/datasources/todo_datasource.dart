import 'package:uuid/uuid.dart';
import '../../core/database/database_helper.dart';
import '../models/todo_model.dart';

/// Abstract class for todo data source
abstract class TodoDataSource {
  Future<List<TodoModel>> getTodos();
  Future<TodoModel> addTodo(TodoModel todo);
  Future<TodoModel> updateTodo(TodoModel todo);
  Future<void> deleteTodo(String id);
  Future<void> toggleTodoStatus(String id);
  Future<TodoModel?> getTodoById(String id);
}

/// Local database implementation for todo data
class LocalTodoDataSource implements TodoDataSource {
  final DatabaseHelper _databaseHelper;
  final Uuid _uuid = const Uuid();

  LocalTodoDataSource(this._databaseHelper);

  @override
  Future<List<TodoModel>> getTodos() async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'todos',
      orderBy: 'created_at DESC',
    );

    return maps.map((map) => _mapToTodoModel(map)).toList();
  }

  @override
  Future<TodoModel?> getTodoById(String id) async {
    final db = await _databaseHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (maps.isEmpty) return null;
    return _mapToTodoModel(maps.first);
  }

  @override
  Future<TodoModel> addTodo(TodoModel todo) async {
    final db = await _databaseHelper.database;
    
    // Generate new ID if not provided
    final newTodo = todo.copyWith(
      id: todo.id.isEmpty ? _uuid.v4() : todo.id,
    );

    await db.insert(
      'todos',
      _todoModelToMap(newTodo),
    );

    return newTodo;
  }

  @override
  Future<TodoModel> updateTodo(TodoModel todo) async {
    final db = await _databaseHelper.database;
    
    final rowsAffected = await db.update(
      'todos',
      _todoModelToMap(todo),
      where: 'id = ?',
      whereArgs: [todo.id],
    );

    if (rowsAffected == 0) {
      throw TodoNotFoundException('Todo with id ${todo.id} not found');
    }

    return todo;
  }

  @override
  Future<void> deleteTodo(String id) async {
    final db = await _databaseHelper.database;
    
    final rowsAffected = await db.delete(
      'todos',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (rowsAffected == 0) {
      throw TodoNotFoundException('Todo with id $id not found');
    }
  }

  @override
  Future<void> toggleTodoStatus(String id) async {
    final db = await _databaseHelper.database;
    
    // Get current todo
    final todo = await getTodoById(id);
    if (todo == null) {
      throw TodoNotFoundException('Todo with id $id not found');
    }

    // Toggle status
    final updatedTodo = todo.copyWith(
      isCompleted: !todo.isCompleted,
      completedAt: !todo.isCompleted ? DateTime.now() : null,
    );

    await db.update(
      'todos',
      _todoModelToMap(updatedTodo),
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Convert database map to TodoModel
  TodoModel _mapToTodoModel(Map<String, dynamic> map) {
    return TodoModel(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String? ?? '',
      isCompleted: (map['is_completed'] as int) == 1,
      priority: map['priority'] as String? ?? 'medium',
      category: map['category'] as String? ?? 'personal',
      createdAt: DateTime.parse(map['created_at'] as String),
      dueDate: map['due_date'] != null 
          ? DateTime.parse(map['due_date'] as String) 
          : null,
      completedAt: map['completed_at'] != null 
          ? DateTime.parse(map['completed_at'] as String) 
          : null,
    );
  }

  /// Convert TodoModel to database map
  Map<String, dynamic> _todoModelToMap(TodoModel todo) {
    return {
      'id': todo.id,
      'title': todo.title,
      'description': todo.description,
      'is_completed': todo.isCompleted ? 1 : 0,
      'priority': todo.priority,
      'category': todo.category,
      'created_at': todo.createdAt.toIso8601String(),
      'due_date': todo.dueDate?.toIso8601String(),
      'completed_at': todo.completedAt?.toIso8601String(),
    };
  }
}

/// Mock implementation for testing (optional - kept for reference)
class MockTodoDataSource implements TodoDataSource {
  final Uuid _uuid = const Uuid();
  final List<TodoModel> _todos = [];

  MockTodoDataSource() {
    _initializeMockData();
  }

  void _initializeMockData() {
    final now = DateTime.now();
    _todos.addAll([
      TodoModel(
        id: _uuid.v4(),
        title: 'Complete Flutter Project',
        description: 'Finish the white-label todo app with BLoC',
        priority: 'high',
        category: 'work',
        createdAt: now.subtract(const Duration(days: 2)),
        dueDate: now.add(const Duration(days: 3)),
      ),
      TodoModel(
        id: _uuid.v4(),
        title: 'Buy Groceries',
        description: 'Milk, eggs, bread, vegetables',
        priority: 'medium',
        category: 'shopping',
        createdAt: now.subtract(const Duration(days: 1)),
        dueDate: now.add(const Duration(days: 1)),
      ),
    ]);
  }

  @override
  Future<List<TodoModel>> getTodos() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_todos);
  }

  @override
  Future<TodoModel?> getTodoById(String id) async {
    await Future.delayed(const Duration(milliseconds: 100));
    try {
      return _todos.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<TodoModel> addTodo(TodoModel todo) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final newTodo = todo.copyWith(
      id: todo.id.isEmpty ? _uuid.v4() : todo.id,
      createdAt: todo.createdAt,
    );
    _todos.insert(0, newTodo);
    return newTodo;
  }

  @override
  Future<TodoModel> updateTodo(TodoModel todo) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _todos.indexWhere((t) => t.id == todo.id);
    if (index != -1) {
      _todos[index] = todo;
      return todo;
    }
    throw TodoNotFoundException('Todo with id ${todo.id} not found');
  }

  @override
  Future<void> deleteTodo(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      _todos.removeAt(index);
    } else {
      throw TodoNotFoundException('Todo with id $id not found');
    }
  }

  @override
  Future<void> toggleTodoStatus(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final index = _todos.indexWhere((t) => t.id == id);
    if (index != -1) {
      final todo = _todos[index];
      _todos[index] = todo.copyWith(
        isCompleted: !todo.isCompleted,
        completedAt: !todo.isCompleted ? DateTime.now() : null,
      );
    } else {
      throw TodoNotFoundException('Todo with id $id not found');
    }
  }
}

/// Custom exception for todo not found
class TodoNotFoundException implements Exception {
  final String message;

  TodoNotFoundException(this.message);

  @override
  String toString() => 'TodoNotFoundException: $message';
}
