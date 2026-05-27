import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart';
import '../../core/models/task.dart';
import '../../core/providers/calendar_provider.dart';
import '../../core/providers/task_provider.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/floating_card.dart';

class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final currentMonth = ref.watch(currentMonthProvider);
    final selectedDate = ref.watch(selectedDateProvider);
    final tasksForSelectedDate = ref.watch(tasksForSelectedDateProvider);
    final allTasks = ref.watch(tasksProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              child: Text(
                'Calendar',
                style: AppTypography.hero.copyWith(
                  color: isDark ? Colors.white : AppColors.midnight,
                ),
              ).animate().fadeIn().slideX(begin: -0.1),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  FloatingCard(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              DateFormat('MMMM yyyy').format(currentMonth),
                              style: AppTypography.section.copyWith(
                                color: isDark ? Colors.white : AppColors.midnight,
                              ),
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.chevron_left_rounded, color: AppColors.muted),
                                  onPressed: () {
                                    ref.read(currentMonthProvider.notifier).state =
                                        DateTime(currentMonth.year, currentMonth.month - 1);
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.chevron_right_rounded, color: AppColors.primary),
                                  onPressed: () {
                                    ref.read(currentMonthProvider.notifier).state =
                                        DateTime(currentMonth.year, currentMonth.month + 1);
                                  },
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        _buildCalendarGrid(context, ref, currentMonth, selectedDate, allTasks, isDark),
                      ],
                    ),
                  ).animate().fadeIn().slideY(begin: 0.1),
                  const SizedBox(height: 24),
                  Text(
                    'Timeline',
                    style: AppTypography.section.copyWith(
                      color: isDark ? Colors.white : AppColors.midnight,
                    ),
                  ).animate().fadeIn(delay: 100.ms),
                  const SizedBox(height: 16),
                  if (tasksForSelectedDate.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 32.0),
                      child: Center(
                        child: Text(
                          'No tasks for this date',
                          style: AppTypography.body.copyWith(color: AppColors.muted),
                        ),
                      ),
                    ).animate().fadeIn(delay: 200.ms)
                  else
                    ...tasksForSelectedDate.map((task) {
                      String timeText = 'All Day';
                      if (task.reminderTime != null) {
                        timeText = DateFormat.jm().format(task.reminderTime!);
                      }
                      return _buildTimelineItem(isDark, timeText, task).animate().fadeIn(delay: 200.ms);
                    }).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarGrid(BuildContext context, WidgetRef ref, DateTime currentMonth, DateTime selectedDate, List<Task> allTasks, bool isDark) {
    final firstDayOfMonth = DateTime(currentMonth.year, currentMonth.month, 1);
    final daysInMonth = DateUtils.getDaysInMonth(currentMonth.year, currentMonth.month);

    int startingWeekday = firstDayOfMonth.weekday; // 1 = Monday, 7 = Sunday
    // Adjust so Sunday is 0 if desired, or keep 1=Monday. Let's stick to default 1=Monday.
    if (startingWeekday == 7) startingWeekday = 0; // Make Sunday 0 for grid alignment

    final totalSlots = ((daysInMonth + startingWeekday) / 7).ceil() * 7;
    final today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'].map((day) {
            return Text(
              day,
              style: AppTypography.smallMedium.copyWith(color: AppColors.muted),
            );
          }).toList(),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemCount: totalSlots,
          itemBuilder: (context, index) {
            if (index < startingWeekday || index >= daysInMonth + startingWeekday) {
              return const SizedBox.shrink();
            }

            final day = index - startingWeekday + 1;
            final date = DateTime(currentMonth.year, currentMonth.month, day);
            final isToday = date == today;
            final isSelected = date == selectedDate;

            final tasksOnDate = allTasks.where((t) =>
                t.dueDate.year == date.year &&
                t.dueDate.month == date.month &&
                t.dueDate.day == date.day).toList();

            final hasTask = tasksOnDate.isNotEmpty;
            final allCompleted = hasTask && tasksOnDate.every((t) => t.isCompleted);

            return GestureDetector(
              onTap: () {
                ref.read(selectedDateProvider.notifier).state = date;
              },
              child: AnimatedContainer(
                duration: 200.ms,
                decoration: BoxDecoration(
                  color: isSelected
                    ? AppColors.primary
                    : (isToday ? AppColors.primary.withOpacity(0.1) : Colors.transparent),
                  borderRadius: BorderRadius.circular(12),
                  border: isToday && !isSelected ? Border.all(color: AppColors.primary.withOpacity(0.5)) : null,
                ),
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '$day',
                      style: AppTypography.smallMedium.copyWith(
                        color: isSelected
                          ? Colors.white
                          : (isToday ? AppColors.primary : (isDark ? Colors.white : AppColors.midnight)),
                      ),
                    ),
                    if (hasTask)
                      Container(
                        margin: const EdgeInsets.only(top: 2),
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected ? Colors.white : (allCompleted ? AppColors.success : AppColors.secondary),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTimelineItem(bool isDark, String time, Task task) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 64,
            child: Text(
              time,
              style: AppTypography.smallMedium.copyWith(color: AppColors.muted),
            ),
          ),
          Container(
            width: 2,
            height: 40,
            color: task.isCompleted ? AppColors.success : AppColors.border,
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),
          Expanded(
            child: Consumer(
              builder: (context, ref, child) {
                return GestureDetector(
                  onTap: () {
                    ref.read(tasksProvider.notifier).toggleTaskCompletion(task);
                  },
                  child: Text(
                    task.title,
                    style: AppTypography.bodyMedium.copyWith(
                      color: task.isCompleted ? AppColors.muted : (isDark ? Colors.white : AppColors.midnight),
                      decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                    ),
                  ),
                );
              }
            ),
          ),
        ],
      ),
    );
  }
}
