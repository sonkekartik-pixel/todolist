import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/providers/stats_provider.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/floating_card.dart';
import '../settings/achievements_screen.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final stats = ref.watch(statsProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              child: Text(
                'Insights',
                style: AppTypography.hero.copyWith(
                  color: isDark ? Colors.white : AppColors.midnight,
                ),
              ).animate().fadeIn().slideX(begin: -0.1),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          title: 'Current Streak',
                          value: '${stats.currentStreak}',
                          subtitle: 'days',
                          icon: Icons.local_fire_department_rounded,
                          color: const Color(0xFFFFB86B),
                        ).animate().fadeIn().slideY(begin: 0.1),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _StatCard(
                          title: 'Completed',
                          value: '${stats.completedTasks}',
                          subtitle: 'tasks',
                          icon: Icons.check_circle_rounded,
                          color: AppColors.success,
                        ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  FloatingCard(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Weekly Activity',
                              style: AppTypography.section.copyWith(
                                color: isDark ? Colors.white : AppColors.midnight,
                              ),
                            ),
                            Text(
                              '${stats.weeklyCompletionRate.toStringAsFixed(0)}% Done',
                              style: AppTypography.smallMedium.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                          height: 160,
                          child: BarChart(
                            BarChartData(
                              alignment: BarChartAlignment.spaceAround,
                              maxY: 1.0,
                              minY: 0,
                              gridData: FlGridData(show: false),
                              titlesData: FlTitlesData(
                                show: true,
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (double value, TitleMeta meta) {
                                      final style = AppTypography.smallMedium.copyWith(
                                        color: value.toInt() == DateTime.now().weekday
                                            ? AppColors.primary
                                            : AppColors.muted,
                                      );
                                      String text;
                                      switch (value.toInt()) {
                                        case 1: text = 'Mon'; break;
                                        case 2: text = 'Tue'; break;
                                        case 3: text = 'Wed'; break;
                                        case 4: text = 'Thu'; break;
                                        case 5: text = 'Fri'; break;
                                        case 6: text = 'Sat'; break;
                                        case 7: text = 'Sun'; break;
                                        default: text = ''; break;
                                      }
                                      return SideTitleWidget(
                                        axisSide: meta.axisSide,

                                        child: Text(text, style: style),
                                      );
                                    },
                                    reservedSize: 28,
                                  ),
                                ),
                                leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                              ),
                              borderData: FlBorderData(show: false),
                              barGroups: List.generate(7, (index) {
                                int weekday = index + 1;
                                double value = stats.weeklyActivity[weekday] ?? 0.0;
                                bool isToday = weekday == DateTime.now().weekday;
                                return BarChartGroupData(
                                  x: weekday,
                                  barRods: [
                                    BarChartRodData(
                                      toY: value,
                                      color: isToday ? AppColors.primary : (isDark ? AppColors.darkBg : AppColors.border),
                                      width: 16,
                                      borderRadius: BorderRadius.circular(4),
                                      backDrawRodData: BackgroundBarChartRodData(
                                        show: true,
                                        toY: 1.0,
                                        color: isDark ? AppColors.darkBg.withOpacity(0.5) : AppColors.border.withOpacity(0.5),
                                      ),
                                    ),
                                  ],
                                );
                              }),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

                  const SizedBox(height: 24),

                  // Simple Mock Achievements link hook
                  FloatingCard(
                    onTap: () { Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AchievementsScreen())); },
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.emoji_events_rounded, color: AppColors.primary),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Achievements',
                                style: AppTypography.bodyMedium.copyWith(
                                  color: isDark ? Colors.white : AppColors.midnight,
                                ),
                              ),
                              Text(
                                'View your goals',
                                style: AppTypography.small.copyWith(color: AppColors.muted),
                              ),
                            ],
                          ),
                        ),
                        Icon(Icons.chevron_right_rounded, color: AppColors.muted),
                      ],
                    ),
                  ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return FloatingCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: AppTypography.hero.copyWith(
                  color: isDark ? Colors.white : AppColors.midnight,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                subtitle,
                style: AppTypography.smallMedium.copyWith(color: AppColors.muted),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: AppTypography.small.copyWith(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}
