import 'package:evently_app/core/errors/exceptions.dart';
import 'package:evently_app/core/errors/failures.dart';
import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:evently_app/features/auth/data/models/user_model.dart';
import 'package:evently_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:evently_app/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/send_password_reset_email_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_up_with_email_usecase.dart';
import 'package:evently_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evently_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_test/flutter_test.dart';

class _StubAuthRemoteDataSource implements AuthRemoteDataSource {
  UserModel? userToReturn;
  AppException? exceptionToThrow;

  @override
  Future<UserModel?> getCurrentUser() async {
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return userToReturn;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    if (exceptionToThrow != null) throw exceptionToThrow!;
  }

  @override
  Future<UserModel> signInWithEmail({
    required String email,
    required String password,
  }) async {
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return userToReturn!;
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return userToReturn!;
  }

  @override
  Future<void> signOut() async {
    if (exceptionToThrow != null) throw exceptionToThrow!;
  }

  @override
  Future<UserModel> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    if (exceptionToThrow != null) throw exceptionToThrow!;
    return userToReturn!;
  }
}

void main() {
  late _StubAuthRemoteDataSource dataSource;
  late AuthRepositoryImpl repository;
  late AuthCubit cubit;

  const sampleUser = UserModel(
    uid: 'uid-1',
    name: 'Ali',
    email: 'ali@example.com',
  );

  setUp(() {
    dataSource = _StubAuthRemoteDataSource();
    repository = AuthRepositoryImpl(dataSource);
    cubit = AuthCubit(
      getCurrentUser: GetCurrentUserUseCase(repository),
      signInWithEmail: SignInWithEmailUseCase(repository),
      signUpWithEmail: SignUpWithEmailUseCase(repository),
      signInWithGoogle: SignInWithGoogleUseCase(repository),
      sendPasswordResetEmail: SendPasswordResetEmailUseCase(repository),
      signOut: SignOutUseCase(repository),
    );
  });

  tearDown(() async {
    await cubit.close();
  });

  group('AuthRepositoryImpl', () {
    test('maps AuthException into Error(AuthFailure)', () async {
      dataSource.exceptionToThrow = const AuthException(
        'Incorrect email or password.',
        code: 'invalid-credential',
      );

      final result = await repository.signInWithEmail(
        email: 'ali@example.com',
        password: 'wrong',
      );

      expect(result, isA<Error<UserEntity>>());
      result.fold(
        onSuccess: (_) => fail('Expected AuthFailure'),
        onError: (failure) {
          expect(failure, isA<AuthFailure>());
          expect(failure.code, 'invalid-credential');
        },
      );
    });
  });

  group('AuthCubit', () {
    test('emits AuthAuthenticated on successful signInWithEmail', () async {
      dataSource.userToReturn = sampleUser;
      final states = <AuthState>[];
      final sub = cubit.stream.listen(states.add);

      await cubit.signInWithEmail(
        email: 'ali@example.com',
        password: 'password123',
      );
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();

      expect(states, [const AuthLoading(), const AuthAuthenticated(sampleUser)]);
      expect(cubit.currentUser, sampleUser);
    });

    test('emits AuthUnauthenticated when Google sign-in is canceled', () async {
      dataSource.exceptionToThrow = const AuthException(
        'Google sign-in was canceled.',
        code: 'canceled',
      );
      final states = <AuthState>[];
      final sub = cubit.stream.listen(states.add);

      await cubit.signInWithGoogle();
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();

      expect(states, [const AuthLoading(), const AuthUnauthenticated()]);
    });

    test('emits AuthPasswordResetSent and AuthUnauthenticated on signOut',
        () async {
      final states = <AuthState>[];
      final sub = cubit.stream.listen(states.add);

      await cubit.sendPasswordResetEmail('ali@example.com');
      await cubit.signOut();
      await Future<void>.delayed(Duration.zero);
      await sub.cancel();

      expect(states, [
        const AuthLoading(),
        const AuthPasswordResetSent(),
        const AuthLoading(),
        const AuthUnauthenticated(),
      ]);
    });
  });
}
