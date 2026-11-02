import 'package:choppacity_ai_tools/core/constants/storage_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  PreferencesService(this._prefs);

  final SharedPreferences _prefs;

  bool get isOnboardingComplete =>
      _prefs.getBool(StorageKeys.isOnboardingComplete) ?? false;

  Future<void> setOnboardingComplete(bool value) =>
      _prefs.setBool(StorageKeys.isOnboardingComplete, value);

  String? get themeMode => _prefs.getString(StorageKeys.themeMode);

  Future<void> setThemeMode(String value) =>
      _prefs.setString(StorageKeys.themeMode, value);
}
