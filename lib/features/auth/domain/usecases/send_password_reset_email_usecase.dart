import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/auth/domain/repositories/auth_repository.dart';

class SendPasswordResetEmailUseCase {
  final AuthRepository _repository;

  const SendPasswordResetEmailUseCase(this._repository);

  Future<Result<void>> call(String email) =>
      _repository.sendPasswordResetEmail(email);
}
