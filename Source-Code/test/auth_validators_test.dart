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

  group('validateName', () {
    test('rejects null, blank, and single-character names', () {
      expect(validateName(null), 'Enter your name');
      expect(validateName(''), 'Enter your name');
      expect(validateName('   '), 'Enter your name');
      expect(validateName('A'), 'Name must be at least 2 characters');
      expect(validateName(' A '), 'Name must be at least 2 characters');
    });

    test('rejects names longer than 80 characters after trimming', () {
      expect(validateName('x' * 80), isNull);
      expect(validateName(' ${'x' * 80} '), isNull);
      expect(validateName('x' * 81), 'Name must be 80 characters or fewer');
    });

    test('accepts multi-word and hyphenated names', () {
      expect(validateName('Alex Rivera'), isNull);
      expect(validateName('  Mary-Jane O\'Connor  '), isNull);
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

  group('validateConfirmPassword', () {
    test('requires confirmation input even when password is empty', () {
      expect(validateConfirmPassword(null, 'password123'), 'Confirm your password');
      expect(validateConfirmPassword('', 'password123'), 'Confirm your password');
      expect(validateConfirmPassword('', ''), 'Confirm your password');
      expect(validateConfirmPassword(null, ''), 'Confirm your password');
    });

    test('rejects mismatches including trailing-space differences', () {
      expect(
        validateConfirmPassword('password124', 'password123'),
        'Passwords do not match',
      );
      expect(
        validateConfirmPassword('password123 ', 'password123'),
        'Passwords do not match',
      );
    });

    test('accepts exact non-empty matches', () {
      expect(validateConfirmPassword('password123', 'password123'), isNull);
    });
  });
}
