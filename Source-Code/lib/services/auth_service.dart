/// Authenticated account profile returned by an [AuthService].
class AuthUser {
  const AuthUser({required this.uid, required this.email, this.displayName});

  final String uid;
  final String email;
  final String? displayName;
}

/// Error raised when authentication fails or is unavailable.
class AuthException implements Exception {
  const AuthException(this.message, {this.code});

  final String message;
  final String? code;

  @override
  String toString() => message;
}

/// Contract for account registration, sign-in, and password recovery.
///
/// To connect a real backend (for example Firebase Auth or Supabase Auth),
/// implement this interface and pass it to `LoginScreen(authService: ...)` or
/// `RegisterScreen(authService: ...)`.
abstract class AuthService {
  Future<AuthUser> signInWithEmail({required String email, required String password});

  Future<AuthUser> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  });

  Future<void> sendPasswordResetEmail({required String email});
}

/// Default service for Train Tail's offline-first build.
///
/// This repository currently has no authentication backend or auth packages
/// (`firebase_auth`, `supabase`, etc.). This implementation never fakes a
/// successful sign-in, registration, or sent reset email; it reports that no
/// provider is connected and reminds the user that training works offline.
class OfflineAuthService implements AuthService {
  const OfflineAuthService();

  @override
  Future<AuthUser> signInWithEmail({
    required String email,
    required String password,
  }) async {
    throw const AuthException(
      'Account sign-in is not connected in this offline build. All training tools work offline without an account.',
      code: 'auth-unavailable',
    );
  }

  @override
  Future<AuthUser> signUpWithEmail({
    required String name,
    required String email,
    required String password,
  }) async {
    throw const AuthException(
      'Account registration is not connected in this offline build. All training tools work offline without an account.',
      code: 'auth-unavailable',
    );
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) async {
    throw const AuthException(
      'Password reset needs a connected authentication provider and is not available offline.',
      code: 'auth-unavailable',
    );
  }
}
