import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';

class ProgressRing extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final double size;

  const ProgressRing({
    Key? key,
    required this.progress,
    this.size = 64,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final int percentage = (progress * 100).round();

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: progress),
            duration: 800.ms,
            curve: Curves.easeOutCubic,
            builder: (context, value, _) {
              return CircularProgressIndicator(
                value: value,
                strokeWidth: 6,
                backgroundColor: isDark
                  ? AppColors.cardDark
                  : AppColors.border,
                valueColor: AlwaysStoppedAnimation<Color>(
                  progress == 1.0 ? AppColors.success : AppColors.primary,
                ),
                strokeCap: StrokeCap.round,
              );
            },
          ),
          Text(
            '$percentage%',
            style: AppTypography.smallMedium.copyWith(
              color: progress == 1.0 ? AppColors.success : (isDark ? Colors.white : AppColors.midnight),
              fontWeight: FontWeight.w700,
            ),
          ).animate(target: progress == 1.0 ? 1 : 0).scale(duration: 300.ms, curve: Curves.easeOutBack),
        ],
      ),
    );
  }
}
