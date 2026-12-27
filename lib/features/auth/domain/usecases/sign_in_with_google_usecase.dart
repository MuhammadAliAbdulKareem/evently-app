import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app/features/auth/domain/repositories/auth_repository.dart';

class SignInWithGoogleUseCase {
  final AuthRepository _repository;

  const SignInWithGoogleUseCase(this._repository);

  Future<Result<UserEntity>> call() => _repository.signInWithGoogle();
}
