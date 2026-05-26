import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/floating_card.dart';

class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
                              'October 2023',
                              style: AppTypography.section.copyWith(
                                color: isDark ? Colors.white : AppColors.midnight,
                              ),
                            ),
                            Row(
                              children: [
                                Icon(Icons.chevron_left_rounded, color: AppColors.muted),
                                const SizedBox(width: 16),
                                Icon(Icons.chevron_right_rounded, color: AppColors.primary),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        // Mock Calendar Grid
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 7,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                          ),
                          itemCount: 31,
                          itemBuilder: (context, index) {
                            final isToday = index == 14;
                            final hasTask = index % 5 == 0;
                            return Container(
                              decoration: BoxDecoration(
                                color: isToday ? AppColors.primary : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              alignment: Alignment.center,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    '${index + 1}',
                                    style: AppTypography.smallMedium.copyWith(
                                      color: isToday
                                        ? Colors.white
                                        : (isDark ? Colors.white : AppColors.midnight),
                                    ),
                                  ),
                                  if (hasTask && !isToday)
                                    Container(
                                      margin: const EdgeInsets.only(top: 2),
                                      width: 4,
                                      height: 4,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.secondary,
                                      ),
                                    ),
                                ],
                              ),
                            );
                          },
                        ),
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
                  _buildTimelineItem(isDark, '10:00 AM', 'Team Standup', true).animate().fadeIn(delay: 200.ms),
                  _buildTimelineItem(isDark, '2:30 PM', 'Design Review', false).animate().fadeIn(delay: 300.ms),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimelineItem(bool isDark, String time, String title, bool isDone) {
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
            color: isDone ? AppColors.success : AppColors.border,
            margin: const EdgeInsets.symmetric(horizontal: 16),
          ),
          Expanded(
            child: Text(
              title,
              style: AppTypography.bodyMedium.copyWith(
                color: isDone ? AppColors.muted : (isDark ? Colors.white : AppColors.midnight),
                decoration: isDone ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
