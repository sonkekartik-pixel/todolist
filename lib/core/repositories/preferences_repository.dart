import 'package:shared_preferences/shared_preferences.dart';

class PreferencesRepository {
  static const String _isFirstLaunchKey = 'isFirstLaunch';
  static const String _themeModeKey = 'themeMode'; // 0: System, 1: Light, 2: Dark

  final SharedPreferences _prefs;

  PreferencesRepository(this._prefs);

  bool get isFirstLaunch {
    return _prefs.getBool(_isFirstLaunchKey) ?? true;
  }

  Future<void> setFirstLaunchComplete() async {
    await _prefs.setBool(_isFirstLaunchKey, false);
  }

  int get themeMode {
    return _prefs.getInt(_themeModeKey) ?? 0;
  }

  Future<void> setThemeMode(int mode) async {
    await _prefs.setInt(_themeModeKey, mode);
  }
}
