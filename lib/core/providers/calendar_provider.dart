import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import '../models/task.dart';
import 'task_provider.dart';

final selectedDateProvider = StateProvider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
});

final currentMonthProvider = StateProvider<DateTime>((ref) {
  final now = DateTime.now();
  return DateTime(now.year, now.month);
});

final tasksForSelectedDateProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(tasksProvider);
  final selectedDate = ref.watch(selectedDateProvider);

  return tasks.where((task) {
    return task.dueDate.year == selectedDate.year &&
           task.dueDate.month == selectedDate.month &&
           task.dueDate.day == selectedDate.day;
  }).toList()..sort((a, b) {
    if (a.reminderTime != null && b.reminderTime != null) {
      return a.reminderTime!.compareTo(b.reminderTime!);
    } else if (a.reminderTime != null) {
      return -1;
    } else if (b.reminderTime != null) {
      return 1;
    }
    return a.dueDate.compareTo(b.dueDate);
  });
});
