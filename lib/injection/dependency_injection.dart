import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Global service locator for dependency injection.
final GetIt sl = GetIt.instance;

/// Initializes core singletons and feature dependencies.
///
/// Feature registrations (settings, auth, events) will be added here
/// step-by-step as each feature migrates to Clean Architecture.
Future<void> initDependencies({SharedPreferences? prefs}) async {
  if (!sl.isRegistered<SharedPreferences>()) {
    final sharedPreferences = prefs ?? await SharedPreferences.getInstance();
    sl.registerSingleton<SharedPreferences>(sharedPreferences);
  }
}
