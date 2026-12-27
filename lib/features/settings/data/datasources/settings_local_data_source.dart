import 'package:evently_app/core/constants/prefs_keys.dart';
import 'package:evently_app/core/errors/exceptions.dart';
import 'package:evently_app/features/settings/data/models/app_settings_model.dart';
import 'package:evently_app/features/settings/domain/entities/app_settings_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class SettingsLocalDataSource {
  Future<AppSettingsModel> getSettings();

  Future<void> setThemeMode(AppThemeMode themeMode);

  Future<void> setLanguage(String languageCode);

  Future<void> completeOnboarding();
}

class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  final SharedPreferences _prefs;

  const SettingsLocalDataSourceImpl(this._prefs);

  @override
  Future<AppSettingsModel> getSettings() async {
    try {
      return AppSettingsModel.fromStorage(
        themeString: _prefs.getString(PrefsKeys.theme),
        languageCode: _prefs.getString(PrefsKeys.language),
        hasSeenOnboarding: _prefs.getBool(PrefsKeys.hasSeenOnboarding),
      );
    } catch (e) {
      throw CacheException('Failed to read settings: $e');
    }
  }

  @override
  Future<void> setThemeMode(AppThemeMode themeMode) async {
    try {
      await _prefs.setString(PrefsKeys.theme, themeMode.name);
    } catch (e) {
      throw CacheException('Failed to save theme mode: $e');
    }
  }

  @override
  Future<void> setLanguage(String languageCode) async {
    try {
      await _prefs.setString(PrefsKeys.language, languageCode);
    } catch (e) {
      throw CacheException('Failed to save language: $e');
    }
  }

  @override
  Future<void> completeOnboarding() async {
    try {
      await _prefs.setBool(PrefsKeys.hasSeenOnboarding, true);
    } catch (e) {
      throw CacheException('Failed to save onboarding state: $e');
    }
  }
}
