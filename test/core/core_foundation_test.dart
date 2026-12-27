import 'package:evently_app/core/constants/firestore_collections.dart';
import 'package:evently_app/core/constants/prefs_keys.dart';
import 'package:evently_app/core/errors/exceptions.dart';
import 'package:evently_app/core/errors/failures.dart';
import 'package:evently_app/core/utils/result.dart';
import 'package:evently_app/core/utils/validators.dart';
import 'package:evently_app/injection/dependency_injection.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() async {
    await sl.reset();
  });

  group('Constants', () {
    test('defines expected Firestore collection and prefs key names', () {
      expect(FirestoreCollections.users, 'users');
      expect(FirestoreCollections.events, 'events');
      expect(PrefsKeys.theme, 'theme');
      expect(PrefsKeys.language, 'language');
      expect(PrefsKeys.hasSeenOnboarding, 'hasSeenOnboarding');
    });
  });

  group('Result & Failures', () {
    test('Success fold invokes onSuccess', () {
      const result = Success<int>(42);
      expect(result.isSuccess, isTrue);
      expect(result.isError, isFalse);

      final output = result.fold(
        onSuccess: (data) => 'ok:$data',
        onError: (failure) => 'err:${failure.message}',
      );
      expect(output, 'ok:42');
    });

    test('Error fold invokes onError and supports Failure value equality', () {
      const f1 = AuthFailure('Invalid credentials', code: 'invalid-credential');
      const f2 = AuthFailure('Invalid credentials', code: 'invalid-credential');
      expect(f1, equals(f2));

      const result = Error<int>(f1);
      expect(result.isError, isTrue);

      final output = result.fold(
        onSuccess: (data) => 'ok:$data',
        onError: (failure) => 'err:${failure.code}',
      );
      expect(output, 'err:invalid-credential');
    });

    test('AppException formats message and optional code', () {
      const ex = ServerException('Timeout', code: 'deadline-exceeded');
      expect(ex.toString(), contains('Timeout'));
      expect(ex.toString(), contains('deadline-exceeded'));
    });
  });

  group('AppValidators', () {
    test('validateRequired rejects null, empty, and whitespace', () {
      expect(AppValidators.validateRequired(null), isNotNull);
      expect(AppValidators.validateRequired(''), isNotNull);
      expect(AppValidators.validateRequired('   '), isNotNull);
      expect(AppValidators.validateRequired('Evently'), isNull);
    });

    test('validateEmail validates format accurately', () {
      expect(AppValidators.validateEmail(''), isNotNull);
      expect(AppValidators.validateEmail('not-an-email'), isNotNull);
      expect(AppValidators.validateEmail('user@domain.com'), isNull);
      expect(AppValidators.validateEmail(' user@example.org '), isNull);
    });

    test('validatePassword enforces minimum length', () {
      expect(AppValidators.validatePassword(''), isNotNull);
      expect(AppValidators.validatePassword('12345'), isNotNull);
      expect(AppValidators.validatePassword('123456'), isNull);
      expect(AppValidators.validatePassword('1234567', minLength: 8), isNotNull);
    });

    test('validateConfirmPassword checks equality', () {
      expect(AppValidators.validateConfirmPassword('', 'secret1'), isNotNull);
      expect(
        AppValidators.validateConfirmPassword('secret2', 'secret1'),
        isNotNull,
      );
      expect(
        AppValidators.validateConfirmPassword('secret1', 'secret1'),
        isNull,
      );
    });
  });

  group('initDependencies', () {
    test('registers SharedPreferences singleton and is idempotent', () async {
      SharedPreferences.setMockInitialValues({'language': 'ar'});
      final prefs = await SharedPreferences.getInstance();

      await initDependencies(prefs: prefs);
      await initDependencies(prefs: prefs);

      expect(sl.isRegistered<SharedPreferences>(), isTrue);
      expect(sl<SharedPreferences>().getString('language'), 'ar');
    });
  });
}
