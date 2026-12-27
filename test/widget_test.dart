import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/features/home/models/event_model.dart';
import 'package:evently_app/features/home/providers/events_provider.dart';
import 'package:evently_app/features/layout/screens/layout_screen.dart';
import 'package:evently_app/features/onboarding/screens/onboarding_start_screen.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:evently_app/injection/dependency_injection.dart';
import 'package:evently_app/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async {
    await sl.reset();
  });

  group('EventsProvider', () {
    test('filters by category and persists favorites, add, and remove',
        () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      final provider = EventsProvider(prefs: prefs);
      await provider.loadEvents();

      expect(provider.allEvents.length, 8);
      expect(provider.favoriteEvents.map((e) => e.id), ['1']);

      provider.setSelectedCategory('sport');
      expect(provider.filteredEvents.length, 1);
      expect(provider.filteredEvents.first.category, 'sport');

      await provider.toggleFavorite('2');
      await provider.addEvent(
        EventModel(
          id: 'custom-1',
          title: 'Custom Event',
          description: 'Added by test',
          bgImageLight: AppAssets.meetingBgCardLight,
          bgImageDark: AppAssets.meetingBgCardDark,
          date: DateTime(2026, 12, 30),
          category: 'meeting',
        ),
      );
      await provider.removeEvent('3');

      final reloaded = EventsProvider(prefs: prefs);
      await reloaded.loadEvents();

      expect(reloaded.allEvents.any((e) => e.id == 'custom-1'), isTrue);
      expect(reloaded.allEvents.any((e) => e.id == '3'), isFalse);
      expect(reloaded.favoriteEvents.map((e) => e.id).toSet(), {'1', '2'});
    });
  });

  group('MyApp initial route', () {
    testWidgets('shows OnboardingStartScreen before onboarding is completed',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      await initDependencies(prefs: prefs);
      final settingsCubit = sl<SettingsCubit>();
      final events = EventsProvider(prefs: prefs);
      await Future.wait([settingsCubit.loadSettings(), events.loadEvents()]);

      await tester.pumpWidget(
        MyApp(settingsCubit: settingsCubit, eventsProvider: events),
      );
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingStartScreen), findsOneWidget);
    });

    testWidgets('shows LayoutScreen after onboarding is completed',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({'hasSeenOnboarding': true});
      final prefs = await SharedPreferences.getInstance();
      await initDependencies(prefs: prefs);
      final settingsCubit = sl<SettingsCubit>();
      final events = EventsProvider(prefs: prefs);
      await Future.wait([settingsCubit.loadSettings(), events.loadEvents()]);

      await tester.pumpWidget(
        MyApp(settingsCubit: settingsCubit, eventsProvider: events),
      );
      await tester.pumpAndSettle();

      expect(find.byType(LayoutScreen), findsOneWidget);
    });
  });
}
