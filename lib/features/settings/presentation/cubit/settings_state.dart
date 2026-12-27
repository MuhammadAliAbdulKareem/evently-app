import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SettingsState extends Equatable {
  final ThemeMode themeMode;
  final Locale locale;
  final bool hasSeenOnboarding;
  final String? errorMessage;

  const SettingsState({
    this.themeMode = ThemeMode.system,
    this.locale = const Locale('en'),
    this.hasSeenOnboarding = false,
    this.errorMessage,
  });

  SettingsState copyWith({
    ThemeMode? themeMode,
    Locale? locale,
    bool? hasSeenOnboarding,
    String? errorMessage,
    bool clearError = false,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
      hasSeenOnboarding: hasSeenOnboarding ?? this.hasSeenOnboarding,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        themeMode,
        locale,
        hasSeenOnboarding,
        errorMessage,
      ];
}
