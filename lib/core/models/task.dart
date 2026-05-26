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
  DateTime? reminder;

  @HiveField(7)
  String? emoji;

  Task({
    String? id,
    required this.title,
    this.notes,
    this.isCompleted = false,
    DateTime? createdAt,
    this.priority = 0,
    this.reminder,
    this.emoji,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  Task copyWith({
    String? title,
    String? notes,
    bool? isCompleted,
    int? priority,
    DateTime? reminder,
    String? emoji,
  }) {
    return Task(
      id: id,
      title: title ?? this.title,
      notes: notes ?? this.notes,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
      priority: priority ?? this.priority,
      reminder: reminder ?? this.reminder,
      emoji: emoji ?? this.emoji,
    );
  }
}
