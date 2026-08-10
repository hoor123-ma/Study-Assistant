import 'package:dart_either/dart_either.dart';
import 'package:study_assistant/core/services/firestore_service.dart';
import 'package:study_assistant/core/utils/error/app_error.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';

abstract class UserRepo {
  Future<Either<AppError, void>> addUser(String collectionName, UserModel user);
  Future<Either<AppError, UserModel>> getUser(
    String collectionName,
    String userId,
  );
}
