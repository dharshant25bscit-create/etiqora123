import 'package:etiqora/utils/auth_validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AuthValidators', () {
    test('validateName checks empty and minimum length', () {
      expect(AuthValidators.validateName(''), isNotNull);
      expect(AuthValidators.validateName('A'), isNotNull);
      expect(AuthValidators.validateName('Aarav'), isNull);
    });

    test('validateEmail validates standard formats', () {
      expect(AuthValidators.validateEmail(''), isNotNull);
      expect(AuthValidators.validateEmail('not-an-email'), isNotNull);
      expect(AuthValidators.validateEmail('user@example'), isNotNull);
      expect(AuthValidators.validateEmail('explorer@etiqora.app'), isNull);
    });

    test('validatePassword enforces length, uppercase, and digit', () {
      expect(AuthValidators.validatePassword(''), isNotNull);
      expect(AuthValidators.validatePassword('short1A'), isNotNull);
      expect(AuthValidators.validatePassword('lowercase1'), isNotNull);
      expect(AuthValidators.validatePassword('NoDigitsHere'), isNotNull);
      expect(AuthValidators.validatePassword('Etiqora2026'), isNull);
    });

    test('validateConfirmPassword matches original password', () {
      expect(
        AuthValidators.validateConfirmPassword('', 'Etiqora2026'),
        isNotNull,
      );
      expect(
        AuthValidators.validateConfirmPassword('Mismatch1', 'Etiqora2026'),
        isNotNull,
      );
      expect(
        AuthValidators.validateConfirmPassword('Etiqora2026', 'Etiqora2026'),
        isNull,
      );
    });
  });
}
