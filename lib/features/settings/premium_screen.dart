import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/primary_button.dart';

class PremiumScreen extends StatelessWidget {
  const PremiumScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.midnight,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.primary.withOpacity(0.2),
                ),
                child: const Icon(Icons.star_rounded, color: AppColors.primary, size: 48),
              ).animate().scale(delay: 100.ms, curve: Curves.easeOutBack),

              const SizedBox(height: 32),

              Text(
                'Unlock\nTapDone Premium',
                style: AppTypography.hero.copyWith(color: Colors.white),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

              const SizedBox(height: 16),

              Text(
                'Access widgets, beautiful premium themes, and advanced insights.',
                style: AppTypography.body.copyWith(color: AppColors.muted),
              ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),

              const SizedBox(height: 48),

              _buildFeatureRow('Widgets for your home screen').animate().fadeIn(delay: 400.ms).slideX(begin: -0.1),
              _buildFeatureRow('Premium cinematic themes').animate().fadeIn(delay: 500.ms).slideX(begin: -0.1),
              _buildFeatureRow('Advanced streak insights').animate().fadeIn(delay: 600.ms).slideX(begin: -0.1),

              const SizedBox(height: 64),

              PrimaryButton(
                text: "Upgrade Now (\$4.99/mo)",
                onPressed: () => Navigator.of(context).pop(),
              ).animate().fadeIn(delay: 700.ms),

              const SizedBox(height: 16),

              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Restore Purchases',
                    style: AppTypography.smallMedium.copyWith(color: AppColors.muted),
                  ),
                ),
              ).animate().fadeIn(delay: 800.ms),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureRow(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary,
            ),
            child: const Icon(Icons.check_rounded, color: Colors.white, size: 16),
          ),
          const SizedBox(width: 16),
          Text(
            text,
            style: AppTypography.bodyMedium.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
