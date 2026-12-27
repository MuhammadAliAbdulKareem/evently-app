import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:evently_app/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:evently_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:evently_app/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/send_password_reset_email_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_up_with_email_usecase.dart';
import 'package:evently_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evently_app/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:evently_app/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:evently_app/features/settings/domain/repositories/settings_repository.dart';
import 'package:evently_app/features/settings/domain/usecases/complete_onboarding_usecase.dart';
import 'package:evently_app/features/settings/domain/usecases/get_settings_usecase.dart';
import 'package:evently_app/features/settings/domain/usecases/set_language_usecase.dart';
import 'package:evently_app/features/settings/domain/usecases/set_theme_mode_usecase.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Global service locator for dependency injection.
final GetIt sl = GetIt.instance;

/// Initializes core singletons and feature dependencies.
Future<void> initDependencies({SharedPreferences? prefs}) async {
  // Core
  if (!sl.isRegistered<SharedPreferences>()) {
    final sharedPreferences = prefs ?? await SharedPreferences.getInstance();
    sl.registerSingleton<SharedPreferences>(sharedPreferences);
  }
  if (!sl.isRegistered<FirebaseAuth>()) {
    sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  }
  if (!sl.isRegistered<FirebaseFirestore>()) {
    sl.registerLazySingleton<FirebaseFirestore>(
      () => FirebaseFirestore.instance,
    );
  }

  // Features
  _initSettingsFeature();
  _initAuthFeature();
}

void _initSettingsFeature() {
  if (!sl.isRegistered<SettingsLocalDataSource>()) {
    sl.registerLazySingleton<SettingsLocalDataSource>(
      () => SettingsLocalDataSourceImpl(sl()),
    );
  }

  if (!sl.isRegistered<SettingsRepository>()) {
    sl.registerLazySingleton<SettingsRepository>(
      () => SettingsRepositoryImpl(sl()),
    );
  }

  if (!sl.isRegistered<GetSettingsUseCase>()) {
    sl.registerLazySingleton(() => GetSettingsUseCase(sl()));
  }
  if (!sl.isRegistered<SetThemeModeUseCase>()) {
    sl.registerLazySingleton(() => SetThemeModeUseCase(sl()));
  }
  if (!sl.isRegistered<SetLanguageUseCase>()) {
    sl.registerLazySingleton(() => SetLanguageUseCase(sl()));
  }
  if (!sl.isRegistered<CompleteOnboardingUseCase>()) {
    sl.registerLazySingleton(() => CompleteOnboardingUseCase(sl()));
  }

  if (!sl.isRegistered<SettingsCubit>()) {
    sl.registerFactory(
      () => SettingsCubit(
        getSettings: sl(),
        setThemeMode: sl(),
        setLanguage: sl(),
        completeOnboarding: sl(),
      ),
    );
  }
}

void _initAuthFeature() {
  if (!sl.isRegistered<AuthRemoteDataSource>()) {
    sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(
        firebaseAuth: sl(),
        firestore: sl(),
      ),
    );
  }

  if (!sl.isRegistered<AuthRepository>()) {
    sl.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(sl()),
    );
  }

  if (!sl.isRegistered<GetCurrentUserUseCase>()) {
    sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));
  }
  if (!sl.isRegistered<SignInWithEmailUseCase>()) {
    sl.registerLazySingleton(() => SignInWithEmailUseCase(sl()));
  }
  if (!sl.isRegistered<SignUpWithEmailUseCase>()) {
    sl.registerLazySingleton(() => SignUpWithEmailUseCase(sl()));
  }
  if (!sl.isRegistered<SignInWithGoogleUseCase>()) {
    sl.registerLazySingleton(() => SignInWithGoogleUseCase(sl()));
  }
  if (!sl.isRegistered<SendPasswordResetEmailUseCase>()) {
    sl.registerLazySingleton(() => SendPasswordResetEmailUseCase(sl()));
  }
  if (!sl.isRegistered<SignOutUseCase>()) {
    sl.registerLazySingleton(() => SignOutUseCase(sl()));
  }

  if (!sl.isRegistered<AuthCubit>()) {
    sl.registerFactory(
      () => AuthCubit(
        getCurrentUser: sl(),
        signInWithEmail: sl(),
        signUpWithEmail: sl(),
        signInWithGoogle: sl(),
        sendPasswordResetEmail: sl(),
        signOut: sl(),
      ),
    );
  }
}
