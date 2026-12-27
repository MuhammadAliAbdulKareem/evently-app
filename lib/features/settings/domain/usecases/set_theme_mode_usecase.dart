import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/settings/domain/entities/app_settings_entity.dart';
import 'package:evently_app/features/settings/domain/repositories/settings_repository.dart';

class SetThemeModeUseCase {
  final SettingsRepository _repository;

  const SetThemeModeUseCase(this._repository);

  Future<Result<void>> call(AppThemeMode themeMode) =>
      _repository.setThemeMode(themeMode);
}
