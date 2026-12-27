import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/settings/domain/entities/app_settings_entity.dart';

abstract class SettingsRepository {
  Future<Result<AppSettingsEntity>> getSettings();

  Future<Result<void>> setThemeMode(AppThemeMode themeMode);

  Future<Result<void>> setLanguage(String languageCode);

  Future<Result<void>> completeOnboarding();
}
