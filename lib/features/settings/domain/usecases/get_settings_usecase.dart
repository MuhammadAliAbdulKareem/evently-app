import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/settings/domain/entities/app_settings_entity.dart';
import 'package:evently_app/features/settings/domain/repositories/settings_repository.dart';

class GetSettingsUseCase {
  final SettingsRepository _repository;

  const GetSettingsUseCase(this._repository);

  Future<Result<AppSettingsEntity>> call() => _repository.getSettings();
}
