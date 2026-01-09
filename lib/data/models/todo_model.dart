import 'package:equatable/equatable.dart';

/// Represents a single Todo item
class TodoModel extends Equatable {
  final String id;
  final String title;
  final String description;
  final bool isCompleted;
  final String priority; // low, medium, high
  final String category; // work, personal, shopping, health
  final DateTime createdAt;
  final DateTime? dueDate;
  final DateTime? completedAt;

  const TodoModel({
    required this.id,
    required this.title,
    this.description = '',
    this.isCompleted = false,
    this.priority = 'medium',
    this.category = 'personal',
    required this.createdAt,
    this.dueDate,
    this.completedAt,
  });

  /// Create a copy with updated fields
  TodoModel copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    String? priority,
    String? category,
    DateTime? createdAt,
    DateTime? dueDate,
    DateTime? completedAt,
  }) {
    return TodoModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  /// Convert from JSON
  factory TodoModel.fromJson(Map<String, dynamic> json) {
    return TodoModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      isCompleted: json['isCompleted'] as bool? ?? false,
      priority: json['priority'] as String? ?? 'medium',
      category: json['category'] as String? ?? 'personal',
      createdAt: DateTime.parse(json['createdAt'] as String),
      dueDate: json['dueDate'] != null
          ? DateTime.parse(json['dueDate'] as String)
          : null,
      completedAt: json['completedAt'] != null
          ? DateTime.parse(json['completedAt'] as String)
          : null,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'isCompleted': isCompleted,
      'priority': priority,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        isCompleted,
        priority,
        category,
        createdAt,
        dueDate,
        completedAt,
      ];
}

/// Enum for filter types
enum TodoFilter {
  all,
  pending,
  completed,
}

/// Enum for sort types
enum TodoSort {
  dateAsc,
  dateDesc,
  priority,
  alphabetical,
}

/// Extension to get filter from string
extension TodoFilterExtension on TodoFilter {
  String get value {
    switch (this) {
      case TodoFilter.all:
        return 'all';
      case TodoFilter.pending:
        return 'pending';
      case TodoFilter.completed:
        return 'completed';
    }
  }

  static TodoFilter fromString(String value) {
    switch (value) {
      case 'pending':
        return TodoFilter.pending;
      case 'completed':
        return TodoFilter.completed;
      default:
        return TodoFilter.all;
    }
  }
}

/// Extension to get sort from string
extension TodoSortExtension on TodoSort {
  String get value {
    switch (this) {
      case TodoSort.dateAsc:
        return 'date_asc';
      case TodoSort.dateDesc:
        return 'date_desc';
      case TodoSort.priority:
        return 'priority';
      case TodoSort.alphabetical:
        return 'alphabetical';
    }
  }

  static TodoSort fromString(String value) {
    switch (value) {
      case 'date_asc':
        return TodoSort.dateAsc;
      case 'date_desc':
        return TodoSort.dateDesc;
      case 'priority':
        return TodoSort.priority;
      case 'alphabetical':
        return TodoSort.alphabetical;
      default:
        return TodoSort.dateDesc;
    }
  }
}
