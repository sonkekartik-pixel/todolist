import 'premium_screen.dart';
import 'widgets_preview_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/typography.dart';
import '../../core/providers/preferences_provider.dart';
import '../../core/providers/task_provider.dart';
import '../../core/widgets/floating_card.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              child: Text(
                'Settings',
                style: AppTypography.hero.copyWith(
                  color: isDark ? Colors.white : AppColors.midnight,
                ),
              ).animate().fadeIn().slideX(begin: -0.1),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                children: [
                  FloatingCard(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      children: [
                        _buildSettingTile(
                          context: context,
                          icon: Icons.palette_rounded,
                          title: 'Appearance',
                          subtitle: _themeModeToString(themeMode),
                          onTap: () => _showThemePicker(context, ref),
                          isDark: isDark,
                        ),
                        _buildSettingTile(
                          context: context,
                          icon: Icons.widgets_rounded,
                          title: 'Widgets',
                          subtitle: 'Add to Home Screen',
                          onTap: () { Navigator.of(context).push(MaterialPageRoute(builder: (_) => const WidgetsPreviewScreen())); },
                          isDark: isDark,
                        ),
                        const Divider(height: 1, indent: 56, endIndent: 16),
                        const Divider(height: 1, indent: 56, endIndent: 16),
                        _buildSettingTile(
                          context: context,
                          icon: Icons.star_rounded,
                          title: 'TapDone Premium',
                          subtitle: 'Unlock widgets & themes',
                          onTap: () { Navigator.of(context).push(MaterialPageRoute(builder: (_) => const PremiumScreen())); },
                          isDark: isDark,
                          iconColor: AppColors.primary,
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),

                  const SizedBox(height: 24),

                  FloatingCard(
                    padding: const EdgeInsets.all(8),
                    child: Column(
                      children: [
                        _buildSettingTile(
                          context: context,
                          icon: Icons.delete_outline_rounded,
                          title: 'Clear All Data',
                          subtitle: 'This cannot be undone',
                          onTap: () {
                            ref.read(taskRepositoryProvider).clearAll();
                            ref.invalidate(tasksProvider);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('All data cleared.')),
                            );
                          },
                          isDark: isDark,
                          iconColor: const Color(0xFFFF6B6B),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
      case ThemeMode.system:
        return 'System';
    }
  }

  void _showThemePicker(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).bottomSheetTheme.backgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Appearance', style: AppTypography.section),
            const SizedBox(height: 24),
            ListTile(
              title: const Text('System'),
              leading: const Icon(Icons.brightness_auto_rounded),
              onTap: () {
                ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.system);
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Light'),
              leading: const Icon(Icons.light_mode_rounded),
              onTap: () {
                ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.light);
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Dark'),
              leading: const Icon(Icons.dark_mode_rounded),
              onTap: () {
                ref.read(themeModeProvider.notifier).setThemeMode(ThemeMode.dark);
                Navigator.pop(context);
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool isDark,
    Color? iconColor,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (iconColor ?? AppColors.primary).withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: iconColor ?? AppColors.primary,
        ),
      ),
      title: Text(
        title,
        style: AppTypography.bodyMedium.copyWith(
          color: isDark ? Colors.white : AppColors.midnight,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: AppTypography.small.copyWith(
          color: isDark ? AppColors.muted : AppColors.midnight.withOpacity(0.6),
        ),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: AppColors.muted.withOpacity(0.5),
      ),
    );
  }
}
