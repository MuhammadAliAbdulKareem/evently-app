import 'package:evently_app/features/settings/domain/entities/app_settings_entity.dart';

class AppSettingsModel extends AppSettingsEntity {
  const AppSettingsModel({
    super.themeMode,
    super.languageCode,
    super.hasSeenOnboarding,
  });

  factory AppSettingsModel.fromStorage({
    String? themeString,
    String? languageCode,
    bool? hasSeenOnboarding,
  }) {
    return AppSettingsModel(
      themeMode: parseThemeMode(themeString),
      languageCode:
          (languageCode != null && languageCode.isNotEmpty) ? languageCode : 'en',
      hasSeenOnboarding: hasSeenOnboarding ?? false,
    );
  }

  static AppThemeMode parseThemeMode(String? value) {
    return switch (value) {
      'light' => AppThemeMode.light,
      'dark' => AppThemeMode.dark,
      _ => AppThemeMode.system,
    };
  }
}
