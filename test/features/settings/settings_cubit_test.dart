import 'package:evently_app/core/errors/exceptions.dart';
import 'package:evently_app/core/errors/failures.dart';
import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:evently_app/features/settings/data/models/app_settings_model.dart';
import 'package:evently_app/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:evently_app/features/settings/domain/entities/app_settings_entity.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:evently_app/injection/dependency_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FailingSettingsDataSource implements SettingsLocalDataSource {
  @override
  Future<void> completeOnboarding() =>
      throw const CacheException('write failed');

  @override
  Future<AppSettingsModel> getSettings() =>
      throw const CacheException('read failed');

  @override
  Future<void> setLanguage(String languageCode) =>
      throw const CacheException('write failed');

  @override
  Future<void> setThemeMode(AppThemeMode themeMode) =>
      throw const CacheException('write failed');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async {
    await sl.reset();
  });

  group('AppSettingsModel', () {
    test('parses stored theme and defaults safely', () {
      final defaults = AppSettingsModel.fromStorage();
      expect(defaults.themeMode, AppThemeMode.system);
      expect(defaults.languageCode, 'en');
      expect(defaults.hasSeenOnboarding, isFalse);

      final custom = AppSettingsModel.fromStorage(
        themeString: 'dark',
        languageCode: 'ar',
        hasSeenOnboarding: true,
      );
      expect(custom.themeMode, AppThemeMode.dark);
      expect(custom.languageCode, 'ar');
      expect(custom.hasSeenOnboarding, isTrue);
    });
  });

  group('SettingsRepositoryImpl', () {
    test('maps CacheException into Error(CacheFailure)', () async {
      final repo = SettingsRepositoryImpl(_FailingSettingsDataSource());

      final getResult = await repo.getSettings();
      expect(getResult, isA<Error<AppSettingsEntity>>());
      getResult.fold(
        onSuccess: (_) => fail('Expected failure'),
        onError: (failure) {
          expect(failure, isA<CacheFailure>());
          expect(failure.message, 'read failed');
        },
      );

      final setResult = await repo.setLanguage('ar');
      expect(setResult, isA<Error<void>>());
    });
  });

  group('SettingsCubit', () {
    test('loads defaults and persists theme, language, and onboarding via DI',
        () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      await initDependencies(prefs: prefs);

      final cubit = sl<SettingsCubit>();
      await cubit.loadSettings();

      expect(cubit.state.themeMode, ThemeMode.system);
      expect(cubit.state.locale, const Locale('en'));
      expect(cubit.state.hasSeenOnboarding, isFalse);

      await cubit.changeTheme(ThemeMode.dark);
      await cubit.changeLanguage('ar');
      await cubit.completeOnboarding();

      expect(cubit.state.themeMode, ThemeMode.dark);
      expect(cubit.state.locale, const Locale('ar'));
      expect(cubit.state.hasSeenOnboarding, isTrue);

      final reloadedCubit = sl<SettingsCubit>();
      await reloadedCubit.loadSettings();

      expect(reloadedCubit.state.themeMode, ThemeMode.dark);
      expect(reloadedCubit.state.locale, const Locale('ar'));
      expect(reloadedCubit.state.hasSeenOnboarding, isTrue);
    });
  });
}
