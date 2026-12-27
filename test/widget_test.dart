import 'package:evently_app/core/constants/app_assets.dart';
import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/features/auth/domain/entities/user_entity.dart';
import 'package:evently_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:evently_app/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/send_password_reset_email_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_in_with_email_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_in_with_google_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_out_usecase.dart';
import 'package:evently_app/features/auth/domain/usecases/sign_up_with_email_usecase.dart';
import 'package:evently_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evently_app/features/auth/presentation/screens/login_screen.dart';
import 'package:evently_app/features/home/models/event_model.dart';
import 'package:evently_app/features/home/providers/events_provider.dart';
import 'package:evently_app/features/layout/screens/layout_screen.dart';
import 'package:evently_app/features/onboarding/screens/onboarding_start_screen.dart';
import 'package:evently_app/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:evently_app/injection/dependency_injection.dart';
import 'package:evently_app/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAuthRepository implements AuthRepository {
  _FakeAuthRepository(this.currentUser);

  final UserEntity? currentUser;

  @override
  Future<Result<UserEntity?>> getCurrentUser() async => Success(currentUser);

  @override
  Future<Result<void>> sendPasswordResetEmail(String email) async =>
      const Success(null);

  @override
  Future<Result<UserEntity>> signInWithEmail({
    required String email,
    required String password,
  }) async =>
      Success(currentUser ?? UserEntity(uid: '1', name: 'Test', email: email));

  @override
  Future<Result<UserEntity>> signInWithGoogle() async =>
      Success(
        currentUser ??
            const UserEntity(uid: '1', name: 'Test', email: 'test@example.com'),
      );

  @override
  Future<Result<void>> signOut() async => const Success(null);

  @override
  Future<Result<UserEntity>> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async =>
      Success(UserEntity(uid: '1', name: name, email: email));
}

AuthCubit _buildFakeAuthCubit(UserEntity? user) {
  final repo = _FakeAuthRepository(user);
  return AuthCubit(
    getCurrentUser: GetCurrentUserUseCase(repo),
    signInWithEmail: SignInWithEmailUseCase(repo),
    signUpWithEmail: SignUpWithEmailUseCase(repo),
    signInWithGoogle: SignInWithGoogleUseCase(repo),
    sendPasswordResetEmail: SendPasswordResetEmailUseCase(repo),
    signOut: SignOutUseCase(repo),
  );
}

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
      final authCubit = _buildFakeAuthCubit(null);
      final events = EventsProvider(prefs: prefs);
      await Future.wait([
        settingsCubit.loadSettings(),
        authCubit.checkSession(),
        events.loadEvents(),
      ]);

      await tester.pumpWidget(
        MyApp(
          settingsCubit: settingsCubit,
          authCubit: authCubit,
          eventsProvider: events,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingStartScreen), findsOneWidget);
    });

    testWidgets('shows LoginScreen when onboarded but unauthenticated',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({'hasSeenOnboarding': true});
      final prefs = await SharedPreferences.getInstance();
      await initDependencies(prefs: prefs);
      final settingsCubit = sl<SettingsCubit>();
      final authCubit = _buildFakeAuthCubit(null);
      final events = EventsProvider(prefs: prefs);
      await Future.wait([
        settingsCubit.loadSettings(),
        authCubit.checkSession(),
        events.loadEvents(),
      ]);

      await tester.pumpWidget(
        MyApp(
          settingsCubit: settingsCubit,
          authCubit: authCubit,
          eventsProvider: events,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('shows LayoutScreen when onboarded and authenticated',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({'hasSeenOnboarding': true});
      final prefs = await SharedPreferences.getInstance();
      await initDependencies(prefs: prefs);
      final settingsCubit = sl<SettingsCubit>();
      final authCubit = _buildFakeAuthCubit(
        const UserEntity(
          uid: 'u1',
          name: 'Muhammad Ali',
          email: 'm@example.com',
        ),
      );
      final events = EventsProvider(prefs: prefs);
      await Future.wait([
        settingsCubit.loadSettings(),
        authCubit.checkSession(),
        events.loadEvents(),
      ]);

      await tester.pumpWidget(
        MyApp(
          settingsCubit: settingsCubit,
          authCubit: authCubit,
          eventsProvider: events,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(LayoutScreen), findsOneWidget);
      expect(find.text('Muhammad Ali'), findsOneWidget);
    });
  });
}
