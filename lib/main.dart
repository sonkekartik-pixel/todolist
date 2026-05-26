import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'core/providers/preferences_provider.dart';
import 'core/providers/task_provider.dart';
import 'core/repositories/task_repository.dart';
import 'features/onboarding/splash_screen.dart';
import 'features/home/main_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  final taskRepo = TaskRepository();
  await taskRepo.init();

  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        taskRepositoryProvider.overrideWithValue(taskRepo),
      ],
      child: const TapDoneApp(),
    ),
  );
}

class TapDoneApp extends ConsumerWidget {
  const TapDoneApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final isFirstLaunch = ref.watch(isFirstLaunchProvider);

    return MaterialApp(
      title: 'TapDone',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      home: isFirstLaunch ? const SplashScreen() : const MainScreen(),
    );
  }
}
