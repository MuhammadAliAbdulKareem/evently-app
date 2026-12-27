import 'package:evently_app/core/providers/settings_provider.dart';
import 'package:evently_app/core/routes/app_router.dart';
import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/theme/app_theme.dart';
import 'package:evently_app/features/home/providers/events_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  final prefs = await SharedPreferences.getInstance();
  final settingsProvider = SettingsProvider(prefs: prefs);
  final eventsProvider = EventsProvider(prefs: prefs);

  await Future.wait([
    settingsProvider.loadSettings(),
    eventsProvider.loadEvents(),
  ]);

  runApp(
    MyApp(
      settingsProvider: settingsProvider,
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
    required this.settingsProvider,
    required this.eventsProvider,
  });

  final SettingsProvider settingsProvider;
  final EventsProvider eventsProvider;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settingsProvider),
        ChangeNotifierProvider.value(value: eventsProvider),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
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
    );
  }
}
