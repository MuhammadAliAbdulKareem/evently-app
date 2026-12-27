import 'package:cloud_firestore/cloud_firestore.dart';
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

  // Feature: Settings
  _initSettingsFeature();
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
