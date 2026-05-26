import '../settings/achievements_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/floating_card.dart';

class StatsScreen extends ConsumerWidget {
  const StatsScreen({Key? key}) : super(key: key);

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
                          value: '12',
                          subtitle: 'days',
                          icon: Icons.local_fire_department_rounded,
                          color: const Color(0xFFFFB86B),
                        ).animate().fadeIn().slideY(begin: 0.1),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _StatCard(
                          title: 'Completed',
                          value: '48',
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
                        Text(
                          'Weekly Activity',
                          style: AppTypography.section.copyWith(
                            color: isDark ? Colors.white : AppColors.midnight,
                          ),
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                          height: 160,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              _buildBar(isDark, 'Mon', 0.4),
                              _buildBar(isDark, 'Tue', 0.7),
                              _buildBar(isDark, 'Wed', 0.5),
                              _buildBar(isDark, 'Thu', 0.9, isToday: true),
                              _buildBar(isDark, 'Fri', 0.3),
                              _buildBar(isDark, 'Sat', 0.0),
                              _buildBar(isDark, 'Sun', 0.0),
                            ],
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
                                '3 unlocked',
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

  Widget _buildBar(bool isDark, String label, double fill, {bool isToday = false}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 32,
          height: 120 * fill,
          decoration: BoxDecoration(
            color: isToday ? AppColors.primary : (isDark ? AppColors.darkBg : AppColors.border),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: AppTypography.smallMedium.copyWith(
            color: isToday ? AppColors.primary : AppColors.muted,
          ),
        ),
      ],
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
