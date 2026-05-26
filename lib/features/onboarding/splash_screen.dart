import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  Future<void> _navigateToNext() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => const OnboardingScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.midnight,
      body: Stack(
        children: [
          // Subtle gradient background
          Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                colors: [Color(0xFF1E163B), AppColors.midnight],
                radius: 1.5,
                center: Alignment(-0.5, -0.5),
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Glowing circular checkmark logo
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.primaryGradient,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.5),
                        blurRadius: 40,
                        spreadRadius: 10,
                      )
                    ],
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: 48,
                  ),
                ).animate()
                 .scale(duration: 800.ms, curve: Curves.easeOutBack)
                 .fadeIn(duration: 800.ms),

                const SizedBox(height: 32),

                Text(
                  'TapDone',
                  style: AppTypography.hero.copyWith(color: Colors.white),
                ).animate()
                 .slideY(begin: 0.5, end: 0, duration: 600.ms, delay: 300.ms, curve: Curves.easeOutCubic)
                 .fadeIn(duration: 600.ms, delay: 300.ms),

                const SizedBox(height: 8),

                Text(
                  'Tasks, but effortless.',
                  style: AppTypography.body.copyWith(color: AppColors.secondary),
                ).animate()
                 .slideY(begin: 0.5, end: 0, duration: 600.ms, delay: 500.ms, curve: Curves.easeOutCubic)
                 .fadeIn(duration: 600.ms, delay: 500.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
