final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]{2,}$');

/// Validates a trimmed email address for sign-in and password reset.
String? validateEmail(String? value) {
  final email = value?.trim() ?? '';
  if (email.isEmpty) {
    return 'Enter your email address';
  }
  if (email.length > 254 || !_emailPattern.hasMatch(email)) {
    return 'Enter a valid email address';
  }
  return null;
}

/// Validates password presence and length before calling the authentication service.
String? validatePassword(String? value) {
  final password = value ?? '';
  if (password.isEmpty) {
    return 'Enter your password';
  }
  if (password.length < 8) {
    return 'Password must be at least 8 characters';
  }
  if (password.length > 128) {
    return 'Password must be 128 characters or fewer';
  }
  return null;
}
