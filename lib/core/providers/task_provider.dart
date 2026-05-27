import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task.dart';
import '../repositories/task_repository.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepository();
});

final tasksProvider = StateNotifierProvider<TaskNotifier, List<Task>>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return TaskNotifier(repository);
});

class TaskNotifier extends StateNotifier<List<Task>> {
  final TaskRepository _repository;

  TaskNotifier(this._repository) : super([]) {
    _loadTasks();
  }

  void _loadTasks() {
    state = _repository.getAllTasks();
  }

  Future<void> addTask(Task task) async {
    await _repository.addTask(task);
    _loadTasks();
  }

  Future<void> toggleTaskCompletion(Task task) async {
    final now = DateTime.now();
    final updatedTask = task.copyWith(
      isCompleted: !task.isCompleted,
      completedAt: !task.isCompleted ? now : task.completedAt, // Keep the old completed at, if copyWith ignored null, we would just maintain it
    );

    // Workaround for copyWith ignoring nulls: manual modification if we want to null it out.
    // Given the task is an object and we just want to update it.
    final finalTask = Task(
       id: updatedTask.id,
       title: updatedTask.title,
       notes: updatedTask.notes,
       isCompleted: updatedTask.isCompleted,
       createdAt: updatedTask.createdAt,
       priority: updatedTask.priority,
       reminderTime: updatedTask.reminderTime,
       emoji: updatedTask.emoji,
       dueDate: updatedTask.dueDate,
       completedAt: !task.isCompleted ? now : null, // Fix memory leak
       category: updatedTask.category,
    );

    await _repository.updateTask(finalTask);
    _loadTasks();
  }

  Future<void> updateTask(Task task) async {
    await _repository.updateTask(task);
    _loadTasks();
  }

  Future<void> deleteTask(String id) async {
    await _repository.deleteTask(id);
    _loadTasks();
  }
}

final incompleteTasksProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(tasksProvider);
  return tasks.where((task) => !task.isCompleted).toList();
});

final completedTasksProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(tasksProvider);
  return tasks.where((task) => task.isCompleted).toList();
});
