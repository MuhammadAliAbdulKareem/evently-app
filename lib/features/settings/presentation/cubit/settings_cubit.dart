import 'package:evently_app/features/settings/domain/entities/app_settings_entity.dart';
import 'package:evently_app/features/settings/domain/usecases/complete_onboarding_usecase.dart';
import 'package:evently_app/features/settings/domain/usecases/get_settings_usecase.dart';
import 'package:evently_app/features/settings/domain/usecases/set_language_usecase.dart';
import 'package:evently_app/features/settings/domain/usecases/set_theme_mode_usecase.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsCubit extends Cubit<SettingsState> {
  final GetSettingsUseCase _getSettings;
  final SetThemeModeUseCase _setThemeMode;
  final SetLanguageUseCase _setLanguage;
  final CompleteOnboardingUseCase _completeOnboarding;

  SettingsCubit({
    required GetSettingsUseCase getSettings,
    required SetThemeModeUseCase setThemeMode,
    required SetLanguageUseCase setLanguage,
    required CompleteOnboardingUseCase completeOnboarding,
  })  : _getSettings = getSettings,
        _setThemeMode = setThemeMode,
        _setLanguage = setLanguage,
        _completeOnboarding = completeOnboarding,
        super(const SettingsState());

  Future<void> loadSettings() async {
    final result = await _getSettings();
    result.fold(
      onSuccess: (settings) {
        emit(
          state.copyWith(
            themeMode: _toFlutterThemeMode(settings.themeMode),
            locale: Locale(settings.languageCode),
            hasSeenOnboarding: settings.hasSeenOnboarding,
            clearError: true,
          ),
        );
      },
      onError: (failure) {
        emit(state.copyWith(errorMessage: failure.message));
      },
    );
  }

  Future<void> changeTheme(ThemeMode themeMode) async {
    emit(state.copyWith(themeMode: themeMode, clearError: true));
    final result = await _setThemeMode(_toAppThemeMode(themeMode));
    result.fold(
      onSuccess: (_) {},
      onError: (failure) => emit(state.copyWith(errorMessage: failure.message)),
    );
  }

  Future<void> changeLanguage(String languageCode) async {
    emit(state.copyWith(locale: Locale(languageCode), clearError: true));
    final result = await _setLanguage(languageCode);
    result.fold(
      onSuccess: (_) {},
      onError: (failure) => emit(state.copyWith(errorMessage: failure.message)),
    );
  }

  Future<void> completeOnboarding() async {
    emit(state.copyWith(hasSeenOnboarding: true, clearError: true));
    final result = await _completeOnboarding();
    result.fold(
      onSuccess: (_) {},
      onError: (failure) => emit(state.copyWith(errorMessage: failure.message)),
    );
  }

  static ThemeMode _toFlutterThemeMode(AppThemeMode mode) {
    return switch (mode) {
      AppThemeMode.light => ThemeMode.light,
      AppThemeMode.dark => ThemeMode.dark,
      AppThemeMode.system => ThemeMode.system,
    };
  }

  static AppThemeMode _toAppThemeMode(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.light => AppThemeMode.light,
      ThemeMode.dark => AppThemeMode.dark,
      ThemeMode.system => AppThemeMode.system,
    };
  }
}
