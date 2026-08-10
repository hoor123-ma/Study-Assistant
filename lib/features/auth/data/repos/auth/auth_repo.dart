import 'package:dart_either/dart_either.dart';
import 'package:study_assistant/core/utils/error/auth_error.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';

abstract class AuthRepo {
  Future<Either<AuthError, UserModel>> signIn(String email, String pass);
  Future<Either<AuthError, UserModel>> signUp(
    String email,
    String pass,
    String name,
  );
  Future<void> signOut();
  Future<Either<AuthError, void>> resetPassword(String emailAddress);
}
