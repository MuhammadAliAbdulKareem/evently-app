import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/auth/domain/repositories/auth_repository.dart';

class SignOutUseCase {
  final AuthRepository _repository;

  const SignOutUseCase(this._repository);

  Future<Result<void>> call() => _repository.signOut();
}
