import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

part 'task.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String? notes;

  @HiveField(3)
  bool isCompleted;

  @HiveField(4)
  DateTime createdAt;

  @HiveField(5)
  int priority; // 0: None, 1: Low, 2: Medium, 3: High

  @HiveField(6)
  DateTime? reminderTime;

  @HiveField(7)
  String? emoji;

  @HiveField(8)
  DateTime dueDate;

  @HiveField(9)
  DateTime? completedAt;

  @HiveField(10)
  String? category;

  Task({
    String? id,
    required this.title,
    this.notes,
    this.isCompleted = false,
    DateTime? createdAt,
    this.priority = 0,
    this.reminderTime,
    this.emoji,
    DateTime? dueDate,
    this.completedAt,
    this.category,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now(),
        dueDate = dueDate ?? DateTime.now();

  Task copyWith({
    String? title,
    String? notes,
    bool? isCompleted,
    int? priority,
    DateTime? reminderTime,
    String? emoji,
    DateTime? dueDate,
    DateTime? completedAt,
    String? category,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
      priority: priority ?? this.priority,
      reminderTime: reminderTime ?? this.reminderTime,
      emoji: emoji ?? this.emoji,
      dueDate: dueDate ?? this.dueDate,
      completedAt: completedAt ?? this.completedAt,
      category: category ?? this.category,
    );
  }
}
