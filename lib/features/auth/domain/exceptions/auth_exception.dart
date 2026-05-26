import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/errors/app_exception.dart';

class AuthException extends AppException {
  const AuthException(super.message);

  factory AuthException.fromFirebase(
    FirebaseAuthException exception,
  ) {
    switch (exception.code) {
      case 'invalid-email':
        return const AuthException(
          'Please enter a valid email address.',
        );

      case 'user-not-found':
        return const AuthException(
          'No account found with this email.',
        );

      case 'wrong-password':
        return const AuthException(
          'Incorrect password.',
        );

      case 'email-already-in-use':
        return const AuthException(
          'This email is already registered.',
        );

      case 'weak-password':
        return const AuthException(
          'Password should be at least 6 characters.',
        );

      case 'network-request-failed':
        return const AuthException(
          'Please check your internet connection.',
        );

      default:
        return AuthException(
          exception.message ??
              'Authentication failed.',
        );
    }
  }
}
