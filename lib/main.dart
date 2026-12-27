import 'package:evently_app/core/routes/app_router.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/theme/app_theme.dart';
import 'package:evently_app/features/home/providers/events_provider.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_state.dart';
import 'package:evently_app/firebase_options.dart';
import 'package:evently_app/injection/dependency_injection.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await initDependencies();

  final settingsCubit = sl<SettingsCubit>();
  final eventsProvider = EventsProvider(prefs: sl<SharedPreferences>());

  await Future.wait([
    settingsCubit.loadSettings(),
    eventsProvider.loadEvents(),
  ]);

  runApp(
    MyApp(
      settingsCubit: settingsCubit,
      eventsProvider: eventsProvider,
    ),
  );

  WidgetsBinding.instance.addPostFrameCallback((_) {
    FlutterNativeSplash.remove();
  });
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.settingsCubit,
    required this.eventsProvider,
  });

  final SettingsCubit settingsCubit;
  final EventsProvider eventsProvider;

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: settingsCubit,
      child: ChangeNotifierProvider.value(
        value: eventsProvider,
        child: BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, settings) {
            return MaterialApp(
              title: 'Evently',
              debugShowCheckedModeBanner: false,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: settings.locale,
              theme: AppTheme.getLightTheme(settings.locale.languageCode),
              darkTheme: AppTheme.getDarkTheme(settings.locale.languageCode),
              themeMode: settings.themeMode,
              initialRoute: settings.hasSeenOnboarding
                  ? AppRoutes.layout
                  : AppRoutes.onboardingStart,
              onGenerateRoute: AppRouter.onGenerateRoute,
            );
          },
        ),
      ),
    );
  }
}
