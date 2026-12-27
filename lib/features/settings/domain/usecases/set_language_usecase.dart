import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/settings/domain/repositories/settings_repository.dart';

class SetLanguageUseCase {
  final SettingsRepository _repository;

  const SetLanguageUseCase(this._repository);

  Future<Result<void>> call(String languageCode) =>
      _repository.setLanguage(languageCode);
}
