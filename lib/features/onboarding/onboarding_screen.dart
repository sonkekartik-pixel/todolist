import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/primary_button.dart';
import 'theme_selection_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                children: [
                  _buildPage(
                    title: 'Get things done without overwhelming systems.',
                    subtitle: 'TapDone keeps productivity simple.',
                    icon: Icons.checklist_rounded,
                    isDark: isDark,
                  ),
                  _buildPage(
                    title: 'Focus on what matters. Leave the rest.',
                    subtitle: 'Effortless flow, zero friction.',
                    icon: Icons.auto_awesome_rounded,
                    isDark: isDark,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      2,
                      (index) => AnimatedContainer(
                        duration: 300.ms,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: _currentPage == index ? 24 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index
                              ? AppColors.primary
                              : AppColors.muted.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  PrimaryButton(
                    text: _currentPage == 0 ? 'Continue' : 'Get Started',
                    onPressed: () {
                      if (_currentPage == 0) {
                        _pageController.nextPage(
                          duration: 400.ms,
                          curve: Curves.easeOutCubic,
                        );
                      } else {
                        Navigator.of(context).pushReplacement(
                          PageRouteBuilder(
                            pageBuilder: (context, animation, secondaryAnimation) => const ThemeSelectionScreen(),
                            transitionsBuilder: (context, animation, secondaryAnimation, child) {
                              return FadeTransition(opacity: animation, child: child);
                            },
                          ),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 160,
            width: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark ? AppColors.cardDark : AppColors.cardLight,
              boxShadow: isDark
                  ? []
                  : [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.08),
                        blurRadius: 32,
                        offset: const Offset(0, 16),
                      )
                    ],
            ),
            child: Icon(
              icon,
              size: 64,
              color: AppColors.primary,
            ),
          ).animate().scale(delay: 200.ms, duration: 600.ms, curve: Curves.easeOutBack),
          const SizedBox(height: 48),
          Text(
            title,
            style: AppTypography.screenTitle,
            textAlign: TextAlign.center,
          ).animate().slideY(begin: 0.2, end: 0, duration: 500.ms, curve: Curves.easeOut).fadeIn(),
          const SizedBox(height: 16),
          Text(
            subtitle,
            style: AppTypography.body.copyWith(
              color: isDark ? AppColors.muted : AppColors.midnight.withOpacity(0.6),
            ),
            textAlign: TextAlign.center,
          ).animate().slideY(begin: 0.2, end: 0, delay: 100.ms, duration: 500.ms, curve: Curves.easeOut).fadeIn(),
        ],
      ),
    );
  }
}
