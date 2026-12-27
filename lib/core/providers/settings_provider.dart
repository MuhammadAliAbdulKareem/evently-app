import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  static const String _themeKey = 'theme';
  static const String _languageKey = 'language';
  static const String _hasSeenOnboardingKey = 'hasSeenOnboarding';

  final SharedPreferences? _injectedPrefs;

  ThemeMode _themeMode = ThemeMode.system;
  Locale _locale = const Locale('en');
  bool _hasSeenOnboarding = false;

  SettingsProvider({SharedPreferences? prefs}) : _injectedPrefs = prefs;

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;
  bool get hasSeenOnboarding => _hasSeenOnboarding;

  Future<SharedPreferences> get _prefs async =>
      _injectedPrefs ?? await SharedPreferences.getInstance();

  Future<void> loadSettings() async {
    final prefs = await _prefs;

    // Load Theme
    final themeString = prefs.getString(_themeKey);
    if (themeString == 'light') {
      _themeMode = ThemeMode.light;
    } else if (themeString == 'dark') {
      _themeMode = ThemeMode.dark;
    } else {
      _themeMode = ThemeMode.system;
    }

    // Load Language
    final languageString = prefs.getString(_languageKey);
    if (languageString != null && languageString.isNotEmpty) {
      _locale = Locale(languageString);
    }

    // Load Onboarding flag
    _hasSeenOnboarding = prefs.getBool(_hasSeenOnboardingKey) ?? false;

    notifyListeners();
  }

  Future<void> changeTheme(ThemeMode themeMode) async {
    _themeMode = themeMode;
    notifyListeners();
    final prefs = await _prefs;
    await prefs.setString(_themeKey, themeMode.name);
  }

  Future<void> changeLanguage(String languageCode) async {
    _locale = Locale(languageCode);
    notifyListeners();
    final prefs = await _prefs;
    await prefs.setString(_languageKey, languageCode);
  }

  Future<void> completeOnboarding() async {
    _hasSeenOnboarding = true;
    notifyListeners();
    final prefs = await _prefs;
    await prefs.setBool(_hasSeenOnboardingKey, true);
  }
}
