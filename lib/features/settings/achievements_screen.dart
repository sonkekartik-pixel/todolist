import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/floating_card.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Achievements'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24.0),
          children: [
            Text(
              'Your journey so far.',
              style: AppTypography.screenTitle.copyWith(
                color: isDark ? Colors.white : AppColors.midnight,
              ),
            ).animate().fadeIn().slideY(begin: 0.1),

            const SizedBox(height: 8),

            Text(
              'Consistency is key. Celebrate your milestones.',
              style: AppTypography.body.copyWith(
                color: isDark ? AppColors.muted : AppColors.midnight.withOpacity(0.6),
              ),
            ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),

            const SizedBox(height: 48),

            _buildBadge(
              isDark: isDark,
              title: 'First Step',
              subtitle: 'Completed your first task.',
              icon: Icons.flag_rounded,
              color: AppColors.primary,
              isUnlocked: true,
              delay: 200,
            ),

            _buildBadge(
              isDark: isDark,
              title: 'On a Roll',
              subtitle: '3-day streak achieved.',
              icon: Icons.local_fire_department_rounded,
              color: const Color(0xFFFFB86B),
              isUnlocked: true,
              delay: 300,
            ),

            _buildBadge(
              isDark: isDark,
              title: 'Unstoppable',
              subtitle: '7-day streak achieved.',
              icon: Icons.bolt_rounded,
              color: const Color(0xFFFF6B6B),
              isUnlocked: true,
              delay: 400,
            ),

            _buildBadge(
              isDark: isDark,
              title: 'Focus Master',
              subtitle: 'Complete 100 tasks.',
              icon: Icons.workspace_premium_rounded,
              color: AppColors.muted,
              isUnlocked: false,
              delay: 500,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge({
    required bool isDark,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required bool isUnlocked,
    required int delay,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: FloatingCard(
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isUnlocked ? color.withOpacity(0.1) : AppColors.muted.withOpacity(0.1),
              ),
              child: Icon(
                icon,
                color: isUnlocked ? color : AppColors.muted.withOpacity(0.5),
                size: 32,
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.bodyMedium.copyWith(
                      color: isDark ? Colors.white : AppColors.midnight,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: AppTypography.small.copyWith(
                      color: isDark ? AppColors.muted : AppColors.midnight.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            if (isUnlocked)
              Icon(Icons.check_circle_rounded, color: AppColors.success)
          ],
        ),
      ).animate().fadeIn(delay: delay.ms).slideX(begin: -0.1),
    );
  }
}
