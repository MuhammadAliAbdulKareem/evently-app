import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/settings/domain/repositories/settings_repository.dart';

class CompleteOnboardingUseCase {
  final SettingsRepository _repository;

  const CompleteOnboardingUseCase(this._repository);

  Future<Result<void>> call() => _repository.completeOnboarding();
}
