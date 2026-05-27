import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/task.dart';
import 'task_provider.dart';

class StatsState {
  final int currentStreak;
  final int completedTasks;
  final int pendingTasks;
  final int totalTasks;
  final double weeklyCompletionRate;
  final Map<int, double> weeklyActivity;

  StatsState({
    required this.currentStreak,
    required this.completedTasks,
    required this.pendingTasks,
    required this.totalTasks,
    required this.weeklyCompletionRate,
    required this.weeklyActivity,
  });
}

final statsProvider = Provider<StatsState>((ref) {
  final tasks = ref.watch(tasksProvider);

  int completedTasks = 0;
  int pendingTasks = 0;
  int currentStreak = 0;

  DateTime now = DateTime.now();
  DateTime today = DateTime(now.year, now.month, now.day);
  DateTime startOfWeek = today.subtract(Duration(days: today.weekday - 1));

  Map<int, int> completionsPerDay = {};
  Map<int, int> totalTasksPerDay = {};

  for (final task in tasks) {
    if (task.isCompleted) {
      completedTasks++;
    } else {
      pendingTasks++;
    }

    // Calculate weekly stats
    if (task.dueDate.isAfter(startOfWeek.subtract(const Duration(days: 1))) &&
        task.dueDate.isBefore(startOfWeek.add(const Duration(days: 7)))) {
      int weekday = task.dueDate.weekday;
      totalTasksPerDay[weekday] = (totalTasksPerDay[weekday] ?? 0) + 1;

      if (task.isCompleted && task.completedAt != null &&
          task.completedAt!.year == task.dueDate.year &&
          task.completedAt!.month == task.dueDate.month &&
          task.completedAt!.day == task.dueDate.day) {
        completionsPerDay[weekday] = (completionsPerDay[weekday] ?? 0) + 1;
      }
    }
  }

  Map<int, double> weeklyActivity = {};
  int weeklyCompletedTasks = 0;
  int weeklyTotalTasks = 0;

  for (int i = 1; i <= 7; i++) {
    int completions = completionsPerDay[i] ?? 0;
    int total = totalTasksPerDay[i] ?? 0;

    weeklyCompletedTasks += completions;
    weeklyTotalTasks += total;

    if (total > 0) {
      weeklyActivity[i] = completions / total;
    } else {
      weeklyActivity[i] = 0.0;
    }
  }

  double weeklyCompletionRate = weeklyTotalTasks > 0 ? (weeklyCompletedTasks / weeklyTotalTasks) * 100 : 0.0;

  // Streak logic
  List<DateTime> completedDates = tasks
      .where((t) => t.isCompleted && t.completedAt != null)
      .map((t) => DateTime(t.completedAt!.year, t.completedAt!.month, t.completedAt!.day))
      .toSet()
      .toList()
      ..sort((a, b) => b.compareTo(a));

  if (completedDates.isNotEmpty) {
    DateTime checkDate = today;
    if (completedDates.first.isBefore(today)) {
       checkDate = today.subtract(const Duration(days: 1));
    }

    if (completedDates.contains(checkDate) || completedDates.contains(today)) {
      currentStreak = 1;
      if (completedDates.contains(today) && completedDates.contains(today.subtract(const Duration(days: 1)))) {
          currentStreak = 2;
          checkDate = today.subtract(const Duration(days: 1));
      }

      for (int i = 0; i < completedDates.length; i++) {
          if (i > 0 && completedDates[i].isBefore(checkDate)) {
             if (checkDate.difference(completedDates[i]).inDays == 1) {
                 currentStreak++;
                 checkDate = completedDates[i];
             } else if (checkDate.difference(completedDates[i]).inDays > 1) {
                 break;
             }
          }
      }
    }
  }


  return StatsState(
    currentStreak: currentStreak,
    completedTasks: completedTasks,
    pendingTasks: pendingTasks,
    totalTasks: tasks.length,
    weeklyCompletionRate: weeklyCompletionRate,
    weeklyActivity: weeklyActivity,
  );
});
