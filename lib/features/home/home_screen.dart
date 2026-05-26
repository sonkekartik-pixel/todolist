import '../tasks/task_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/providers/task_provider.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/progress_ring.dart';
import '../tasks/task_card.dart';
import '../tasks/add_task_bottom_sheet.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({Key? key}) : super(key: key);

  void _showAddTaskSheet(BuildContext context) {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).bottomSheetTheme.backgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: const AddTaskBottomSheet(),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(tasksProvider);
    final incompleteTasks = ref.watch(incompleteTasksProvider);
    final completedTasks = ref.watch(completedTasksProvider);

    final progress = tasks.isEmpty
        ? 0.0
        : completedTasks.length / tasks.length;

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Today',
                        style: AppTypography.hero.copyWith(
                          color: isDark ? Colors.white : AppColors.midnight,
                        ),
                      ).animate().fadeIn().slideX(begin: -0.1),
                      const SizedBox(height: 4),
                      Text(
                        tasks.isEmpty
                            ? 'No tasks yet'
                            : '${incompleteTasks.length} left • ${completedTasks.length} done',
                        style: AppTypography.bodyMedium.copyWith(
                          color: isDark ? AppColors.muted : AppColors.midnight.withOpacity(0.6),
                        ),
                      ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1),
                    ],
                  ),
                  ProgressRing(progress: progress).animate().scale(delay: 200.ms, duration: 400.ms, curve: Curves.easeOutBack),
                ],
              ),
            ),

            Expanded(
              child: tasks.isEmpty
                  ? _buildEmptyState(isDark)
                  : ListView(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      children: [
                        ...incompleteTasks.map((t) => TaskCard(
                              key: ValueKey('${t.id}_${t.isCompleted}'),
                              task: t,
                              onToggle: () => ref.read(tasksProvider.notifier).toggleTaskCompletion(t),
                              onTap: () { Navigator.of(context).push(PageRouteBuilder(pageBuilder: (context, anim, secAnim) => TaskDetailsScreen(task: t), transitionsBuilder: (context, anim, secAnim, child) => FadeTransition(opacity: anim, child: child))); },
                            )),
                        if (completedTasks.isNotEmpty) ...[
                          const SizedBox(height: 24),
                          Text(
                            'Completed',
                            style: AppTypography.section.copyWith(
                              color: isDark ? AppColors.muted : AppColors.midnight.withOpacity(0.5),
                            ),
                          ).animate().fadeIn(),
                          const SizedBox(height: 8),
                          ...completedTasks.map((t) => TaskCard(
                                key: ValueKey('${t.id}_${t.isCompleted}'),
                                task: t,
                                onToggle: () => ref.read(tasksProvider.notifier).toggleTaskCompletion(t),
                                onTap: () { Navigator.of(context).push(PageRouteBuilder(pageBuilder: (context, anim, secAnim) => TaskDetailsScreen(task: t), transitionsBuilder: (context, anim, secAnim, child) => FadeTransition(opacity: anim, child: child))); },
                              )),
                        ]
                      ],
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTaskSheet(context),
        backgroundColor: AppColors.primary,
        elevation: 8,
        shadowColor: AppColors.primary.withOpacity(0.4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: const Icon(Icons.add_rounded, size: 32, color: Colors.white),
      ).animate().scale(delay: 300.ms, duration: 400.ms, curve: Curves.easeOutBack),
      bottomNavigationBar: null,
    );
  }

  Widget _buildEmptyState(bool isDark) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark ? AppColors.cardDark : AppColors.cardLight,
            ),
            child: Icon(
              Icons.done_all_rounded,
              size: 48,
              color: AppColors.muted.withOpacity(0.5),
            ),
          ).animate().scale(delay: 300.ms, curve: Curves.easeOutBack),
          const SizedBox(height: 24),
          Text(
            'All clear for today.',
            style: AppTypography.section.copyWith(
              color: isDark ? AppColors.muted : AppColors.midnight.withOpacity(0.6),
            ),
          ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
        ],
      ),
    );
  }
}
