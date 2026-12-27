import 'package:equatable/equatable.dart';

/// Pure Dart theme mode representation used inside the domain layer.
enum AppThemeMode { system, light, dark }

class AppSettingsEntity extends Equatable {
  final AppThemeMode themeMode;
  final String languageCode;
  final bool hasSeenOnboarding;

  const AppSettingsEntity({
    this.themeMode = AppThemeMode.system,
    this.languageCode = 'en',
    this.hasSeenOnboarding = false,
  });

  AppSettingsEntity copyWith({
    AppThemeMode? themeMode,
    String? languageCode,
    bool? hasSeenOnboarding,
  }) {
    return AppSettingsEntity(
      themeMode: themeMode ?? this.themeMode,
      languageCode: languageCode ?? this.languageCode,
      hasSeenOnboarding: hasSeenOnboarding ?? this.hasSeenOnboarding,
    );
  }

  @override
  List<Object?> get props => [themeMode, languageCode, hasSeenOnboarding];
}
