import 'package:evently_app/core/errors/exceptions.dart';
import 'package:evently_app/core/errors/failures.dart';
import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:evently_app/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  const AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<Result<UserEntity?>> getCurrentUser() async {
    try {
      final user = await _remoteDataSource.getCurrentUser();
      return Success(user);
    } on AuthException catch (e) {
      return Error(AuthFailure(e.message, code: e.code));
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message, code: e.code));
    }
  }

  @override
  Future<Result<UserEntity>> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remoteDataSource.signInWithEmail(
        email: email,
        password: password,
      );
      return Success(user);
    } on AuthException catch (e) {
      return Error(AuthFailure(e.message, code: e.code));
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message, code: e.code));
    }
  }

  @override
  Future<Result<UserEntity>> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remoteDataSource.signUpWithEmail(
        name: name,
        email: email,
        password: password,
      );
      return Success(user);
    } on AuthException catch (e) {
      return Error(AuthFailure(e.message, code: e.code));
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message, code: e.code));
    }
  }

  @override
  Future<Result<UserEntity>> signInWithGoogle() async {
    try {
      final user = await _remoteDataSource.signInWithGoogle();
      return Success(user);
    } on AuthException catch (e) {
      return Error(AuthFailure(e.message, code: e.code));
    } on ServerException catch (e) {
      return Error(ServerFailure(e.message, code: e.code));
    }
  }

  @override
  Future<Result<void>> sendPasswordResetEmail(String email) async {
    try {
      await _remoteDataSource.sendPasswordResetEmail(email);
      return const Success(null);
    } on AuthException catch (e) {
      return Error(AuthFailure(e.message, code: e.code));
    }
  }

  @override
  Future<Result<void>> signOut() async {
    try {
      await _remoteDataSource.signOut();
      return const Success(null);
    } on AuthException catch (e) {
      return Error(AuthFailure(e.message, code: e.code));
    }
  }
}
