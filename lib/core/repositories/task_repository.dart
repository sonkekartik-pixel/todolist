import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';

class TaskRepository {
  static const String _boxName = 'tasksBoxV2';

  Future<void> init() async {
    Hive.registerAdapter(TaskAdapter());
    await Hive.openBox<Task>(_boxName);
  }

  Box<Task> get _box => Hive.box<Task>(_boxName);

  List<Task> getAllTasks() {
    return _box.values.toList()..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  List<Task> getIncompleteTasks() {
    return getAllTasks().where((t) => !t.isCompleted).toList();
  }

  Future<void> addTask(Task task) async {
    await _box.put(task.id, task);
  }

  Future<void> updateTask(Task task) async {
    await _box.put(task.id, task);
  }

  Future<void> deleteTask(String id) async {
    await _box.delete(id);
  }

  Future<void> clearAll() async {
    await _box.clear();
  }
}
