import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app/features/auth/domain/repositories/auth_repository.dart';

class SignUpWithEmailUseCase {
  final AuthRepository _repository;

  const SignUpWithEmailUseCase(this._repository);

  Future<Result<UserEntity>> call({
    required String name,
    required String email,
    required String password,
  }) =>
      _repository.signUpWithEmail(name: name, email: email, password: password);
}
