import 'package:evently_app/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/send_password_reset_email_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_up_with_email_usecase.dart';
import 'package:evently_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required GetCurrentUserUseCase getCurrentUser,
    required SignInWithEmailUseCase signInWithEmail,
    required SignUpWithEmailUseCase signUpWithEmail,
    required SignInWithGoogleUseCase signInWithGoogle,
    required SendPasswordResetEmailUseCase sendPasswordResetEmail,
    required SignOutUseCase signOut,
  })  : _getCurrentUser = getCurrentUser,
        _signInWithEmail = signInWithEmail,
        _signUpWithEmail = signUpWithEmail,
        _signInWithGoogle = signInWithGoogle,
        _sendPasswordResetEmail = sendPasswordResetEmail,
        _signOut = signOut,
        super(const AuthInitial());

  final GetCurrentUserUseCase _getCurrentUser;
  final SignInWithEmailUseCase _signInWithEmail;
  final SignUpWithEmailUseCase _signUpWithEmail;
  final SignInWithGoogleUseCase _signInWithGoogle;
  final SendPasswordResetEmailUseCase _sendPasswordResetEmail;
  final SignOutUseCase _signOut;

  UserEntity? get currentUser {
    final current = state;
    if (current is AuthAuthenticated) return current.user;
    return null;
  }

  Future<void> checkSession() async {
    final result = await _getCurrentUser();
    result.fold(
      onSuccess: (user) {
        if (user != null) {
          emit(AuthAuthenticated(user));
        } else {
          emit(const AuthUnauthenticated());
        }
      },
      onError: (_) => emit(const AuthUnauthenticated()),
    );
  }

  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());
    final result = await _signInWithEmail(email: email, password: password);
    result.fold(
      onSuccess: (user) => emit(AuthAuthenticated(user)),
      onError: (failure) => emit(AuthError(failure.message)),
    );
  }

  Future<void> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(const AuthLoading());
    final result = await _signUpWithEmail(
      name: name,
      email: email,
      password: password,
    );
    result.fold(
      onSuccess: (user) => emit(AuthAuthenticated(user)),
      onError: (failure) => emit(AuthError(failure.message)),
    );
  }

  Future<void> signInWithGoogle() async {
    emit(const AuthLoading());
    final result = await _signInWithGoogle();
    result.fold(
      onSuccess: (user) => emit(AuthAuthenticated(user)),
      onError: (failure) {
        if (failure.code == 'canceled') {
          emit(const AuthUnauthenticated());
        } else {
          emit(AuthError(failure.message));
        }
      },
    );
  }

  Future<void> sendPasswordResetEmail(String email) async {
    emit(const AuthLoading());
    final result = await _sendPasswordResetEmail(email);
    result.fold(
      onSuccess: (_) => emit(const AuthPasswordResetSent()),
      onError: (failure) => emit(AuthError(failure.message)),
    );
  }

  Future<void> signOut() async {
    emit(const AuthLoading());
    final result = await _signOut();
    result.fold(
      onSuccess: (_) => emit(const AuthUnauthenticated()),
      onError: (failure) => emit(AuthError(failure.message)),
    );
  }
}
