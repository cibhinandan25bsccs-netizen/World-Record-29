import 'package:flutter_test/flutter_test.dart';
import 'package:train_tail/utils/auth_validators.dart';

void main() {
  group('validateEmail', () {
    test('rejects null and blank values', () {
      expect(validateEmail(null), 'Enter your email address');
      expect(validateEmail(''), 'Enter your email address');
      expect(validateEmail('   '), 'Enter your email address');
    });

    test('rejects malformed email addresses', () {
      expect(validateEmail('plainaddress'), 'Enter a valid email address');
      expect(validateEmail('missing@domain'), 'Enter a valid email address');
      expect(validateEmail('@domain.com'), 'Enter a valid email address');
      expect(validateEmail('two@@domain.com'), 'Enter a valid email address');
      expect(validateEmail('has space@domain.com'), 'Enter a valid email address');
    });

    test('accepts valid addresses with surrounding whitespace', () {
      expect(validateEmail('owner@example.com'), isNull);
      expect(validateEmail('  dog.trainer+tail@example.co.uk  '), isNull);
    });
  });

  group('validatePassword', () {
    test('rejects empty and short passwords', () {
      expect(validatePassword(null), 'Enter your password');
      expect(validatePassword(''), 'Enter your password');
      expect(validatePassword('1234567'), 'Password must be at least 8 characters');
    });

    test('accepts passwords of 8 to 128 characters', () {
      expect(validatePassword('12345678'), isNull);
      expect(validatePassword('paws-and-treats!'), isNull);
      expect(validatePassword('x' * 128), isNull);
    });

    test('rejects passwords longer than 128 characters', () {
      expect(validatePassword('x' * 129), 'Password must be 128 characters or fewer');
    });
  });
}
