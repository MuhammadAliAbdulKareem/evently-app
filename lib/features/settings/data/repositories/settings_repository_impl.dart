import 'package:evently_app/core/errors/exceptions.dart';
import 'package:evently_app/core/errors/failures.dart';
import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:evently_app/features/settings/domain/entities/app_settings_entity.dart';
import 'package:evently_app/features/settings/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsLocalDataSource _localDataSource;

  const SettingsRepositoryImpl(this._localDataSource);

  @override
  Future<Result<AppSettingsEntity>> getSettings() async {
    try {
      final settings = await _localDataSource.getSettings();
      return Success(settings);
    } on CacheException catch (e) {
      return Error(CacheFailure(e.message, code: e.code));
    }
  }

  @override
  Future<Result<void>> setThemeMode(AppThemeMode themeMode) async {
    try {
      await _localDataSource.setThemeMode(themeMode);
      return const Success(null);
    } on CacheException catch (e) {
      return Error(CacheFailure(e.message, code: e.code));
    }
  }

  @override
  Future<Result<void>> setLanguage(String languageCode) async {
    try {
      await _localDataSource.setLanguage(languageCode);
      return const Success(null);
    } on CacheException catch (e) {
      return Error(CacheFailure(e.message, code: e.code));
    }
  }

  @override
  Future<Result<void>> completeOnboarding() async {
    try {
      await _localDataSource.completeOnboarding();
      return const Success(null);
    } on CacheException catch (e) {
      return Error(CacheFailure(e.message, code: e.code));
    }
  }
}
