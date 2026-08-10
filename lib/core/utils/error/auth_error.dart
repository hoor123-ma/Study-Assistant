import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_assistant/core/utils/error/app_error.dart';

class AuthError extends AppError {
  const AuthError({required super.errorMsg});

  factory AuthError.fromFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'weak-password':
        return const AuthError(errorMsg: 'The password provided is too weak.');

      case 'email-already-in-use':
        return const AuthError(
          errorMsg: 'An account already exists for that email.',
        );

      case 'user-not-found':
        return const AuthError(errorMsg: 'No user found for that email.');

      case 'wrong-password':
        return const AuthError(errorMsg: 'Wrong password provided.');

      case 'invalid-email':
        return const AuthError(errorMsg: 'The email address is invalid.');

      case 'invalid-credential':
        return const AuthError(errorMsg: 'Invalid email or password.');

      default:
        return AuthError(errorMsg: e.message ?? 'Something went wrong.');
    }
  }
}
