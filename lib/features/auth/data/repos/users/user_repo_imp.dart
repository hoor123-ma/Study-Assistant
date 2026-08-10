import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_either/dart_either.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/core/consts/collection_consts.dart';

import 'package:study_assistant/core/services/cache/hive_service.dart';
import 'package:study_assistant/core/services/cache/shared_prefrence_services.dart';
import 'package:study_assistant/core/services/firestore_service.dart';
import 'package:study_assistant/core/utils/error/app_error.dart';
import 'package:study_assistant/core/utils/error/firestore_error.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';
import 'package:study_assistant/features/auth/data/repos/users/user_repo.dart';

class UserRepoImp extends UserRepo {
  final FirestoreService firestoreService;
  final HiveService hiveService;
  final SharedPreferencesService sharedPrefrence;
  UserRepoImp({
    required this.firestoreService,
    required this.hiveService,
    required this.sharedPrefrence,
  });

  @override
  Future<Either<AppError, void>> addUser(
    String collectionName,
    UserModel user,
  ) async {
    try {
      await firestoreService.setDoc(collectionName, user.uid, user.toJson());
      await hiveService.set(userBox, user.uid, user);
      await sharedPrefrence.set(currentUserIdKey, user.uid);

      return Right(null);
    } catch (e) {
      if (e is FirebaseException) {
        return Left(FirestoreError.fromFirebaseException(e));
      } else {
        return Left(
          FirestoreError(errorMsg: "Unexpected error, please try again later."),
        );
      }
    }
  }

  @override
  Future<Either<AppError, UserModel>> getUser(
    String collectionName,
    String userId,
  ) async {
    try {
      final cachedUser = hiveService.get(userBox, userId);
      if (cachedUser != null) {
        return Right(cachedUser as UserModel);
      }

      final result = await firestoreService.getDoc(collectionName, userId);
      final data = result.data();
      if (data == null) {
        return const Left(FirestoreError(errorMsg: 'User not found.'));
      }
      final user = UserModel.fromJson(data);
      hiveService.set(userBox, user.uid, user);
      await sharedPrefrence.set("userId", user.uid);

      return Right(user);
    } on FirebaseException catch (e) {
      return Left(FirestoreError.fromFirebaseException(e));
    } catch (_) {
      return const Left(
        FirestoreError(errorMsg: 'Unexpected error, please try again later.'),
      );
    }
  }
}
