import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../repositories/preferences_repository.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError();
});

final preferencesRepositoryProvider = Provider<PreferencesRepository>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return PreferencesRepository(prefs);
});

final isFirstLaunchProvider = StateProvider<bool>((ref) {
  final repo = ref.watch(preferencesRepositoryProvider);
  return repo.isFirstLaunch;
});

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  final repo = ref.watch(preferencesRepositoryProvider);
  return ThemeModeNotifier(repo);
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final PreferencesRepository _repo;

  ThemeModeNotifier(this._repo) : super(_getModeFromInt(_repo.themeMode));

  static ThemeMode _getModeFromInt(int value) {
    switch (value) {
      case 1:
        return ThemeMode.light;
      case 2:
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    int value = 0;
    if (mode == ThemeMode.light) value = 1;
    if (mode == ThemeMode.dark) value = 2;
    await _repo.setThemeMode(value);
  }
}
