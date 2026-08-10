// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dart_either/dart_either.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:study_assistant/core/consts/collection_consts.dart';

import 'package:study_assistant/core/services/auth_service.dart';
import 'package:study_assistant/core/utils/error/auth_error.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';
import 'package:study_assistant/features/auth/data/repos/auth/auth_repo.dart';
import 'package:study_assistant/features/auth/data/repos/users/user_repo.dart';
import 'package:study_assistant/features/auth/data/repos/users/user_repo_imp.dart';

class AuthRepoImp extends AuthRepo {
  final AuthService authService;
  UserRepo userRepo;

  AuthRepoImp({required this.authService, required this.userRepo});
  @override
  Future<Either<AuthError, UserModel>> signIn(String email, String pass) async {
    try {
      final UserCredential credential = await authService
          .signInWithEmailandPassword(email, pass);

      final eitherUser = await userRepo.getUser(
        userCollction,
        credential.user!.uid,
      );

      return eitherUser.fold(
        ifLeft: (error) {
          return Left(AuthError(errorMsg: error.errorMsg));
        },
        ifRight: (user) {
          return Right(
            UserModel(
              uid: credential.user!.uid,
              name: user.name,
              email: credential.user!.email!,
            ),
          );
        },
      );
    } catch (e) {
      if (e is FirebaseAuthException) {
        return Left(AuthError.fromFirebaseAuthException(e));
      } else {
        return Left(
          AuthError(errorMsg: "Unexpexted error please try again later"),
        );
      }
    }
  }

  @override
  Future<Either<AuthError, UserModel>> signUp(
    String email,
    String pass,
    String name,
  ) async {
    try {
      final UserCredential credential = await authService
          .createUserWithEmailAndPassword(email, pass);
      UserModel user = UserModel(
        uid: credential.user!.uid,
        name: name,
        email: credential.user!.email!,
      );
      await userRepo.addUser(userCollction, user);
      return Right(user);
    } catch (e) {
      if (e is FirebaseAuthException) {
        return Left(AuthError.fromFirebaseAuthException(e));
      } else {
        return Left(
          AuthError(errorMsg: "Unexpexted error, please try again later."),
        );
      }
    }
  }

  @override
  Future<void> signOut() async {
    await authService.signOut();
  }

  @override
  Future<Either<AuthError, void>> resetPassword(String emailAddress) async {
    try {
      return Right(await authService.passwordResetEmail(emailAddress));
    } catch (e) {
      if (e is FirebaseAuthException) {
        return Left(AuthError.fromFirebaseAuthException(e));
      } else {
        return Left(
          AuthError(errorMsg: "Unexpected error, please try again later."),
        );
      }
    }
  }
}
