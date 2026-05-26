import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/floating_card.dart';

class WidgetsPreviewScreen extends StatelessWidget {
  const WidgetsPreviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Widgets Setup'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bring tasks to your Home Screen.',
                style: AppTypography.screenTitle.copyWith(
                  color: isDark ? Colors.white : AppColors.midnight,
                ),
              ).animate().fadeIn().slideY(begin: 0.1),

              const SizedBox(height: 8),

              Text(
                'Preview how TapDone looks right next to your apps. (Coming soon to native widget center).',
                style: AppTypography.body.copyWith(
                  color: isDark ? AppColors.muted : AppColors.midnight.withOpacity(0.6),
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),

              const SizedBox(height: 48),

              _WidgetPreviewBox(
                title: 'Small',
                isDark: isDark,
                child: Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.cardDark : AppColors.cardLight,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: isDark ? [] : [
                      BoxShadow(
                        color: AppColors.midnight.withOpacity(0.04),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      )
                    ]
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.check_circle_rounded, color: AppColors.primary),
                          Text('3 left', style: AppTypography.smallMedium.copyWith(color: AppColors.muted)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Finish design', style: AppTypography.smallMedium.copyWith(color: isDark ? Colors.white : AppColors.midnight)),
                          const SizedBox(height: 4),
                          Text('Reply emails', style: AppTypography.smallMedium.copyWith(color: isDark ? Colors.white : AppColors.midnight)),
                        ],
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

              const SizedBox(height: 32),

              _WidgetPreviewBox(
                title: 'Medium',
                isDark: isDark,
                child: Container(
                  width: double.infinity,
                  height: 160,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.cardDark : AppColors.cardLight,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: isDark ? [] : [
                      BoxShadow(
                        color: AppColors.midnight.withOpacity(0.04),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      )
                    ]
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Today', style: AppTypography.smallMedium.copyWith(color: AppColors.muted)),
                            const SizedBox(height: 16),
                            _mockTask(isDark, 'Review PRs', true),
                            _mockTask(isDark, 'Call mom', false),
                            _mockTask(isDark, 'Gym', false),
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          CircularProgressIndicator(
                            value: 0.33,
                            strokeWidth: 6,
                            backgroundColor: AppColors.border,
                            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                          ),
                          Text('33%', style: AppTypography.smallMedium.copyWith(fontWeight: FontWeight.bold, color: isDark ? Colors.white : AppColors.midnight)),
                        ],
                      ),
                    ],
                  ),
                ),
              ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mockTask(bool isDark, String text, bool isDone) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(
            isDone ? Icons.check_circle_rounded : Icons.circle_outlined,
            size: 16,
            color: isDone ? AppColors.primary : AppColors.muted,
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: AppTypography.smallMedium.copyWith(
              color: isDone ? AppColors.muted : (isDark ? Colors.white : AppColors.midnight),
              decoration: isDone ? TextDecoration.lineThrough : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _WidgetPreviewBox extends StatelessWidget {
  final String title;
  final bool isDark;
  final Widget child;

  const _WidgetPreviewBox({
    required this.title,
    required this.isDark,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTypography.section.copyWith(
            color: isDark ? Colors.white : AppColors.midnight,
          ),
        ),
        const SizedBox(height: 16),
        Center(child: child),
      ],
    );
  }
}
