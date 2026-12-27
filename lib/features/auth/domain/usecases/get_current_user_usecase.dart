import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app/features/auth/domain/repositories/auth_repository.dart';

class GetCurrentUserUseCase {
  final AuthRepository _repository;

  const GetCurrentUserUseCase(this._repository);

  Future<Result<UserEntity?>> call() => _repository.getCurrentUser();
}
