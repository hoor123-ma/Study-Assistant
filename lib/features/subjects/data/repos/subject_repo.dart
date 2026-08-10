import 'package:dart_either/dart_either.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/core/utils/error/app_error.dart';

abstract class SubjectRepo {
  Future<Either<AppError, void>> addSubject(SubjectModel subject);

  Future<Either<AppError, void>> deleteSubject(SubjectModel subject);

  Future<Either<AppError, List<SubjectModel>>> getSubjects(String uId);

  Future<Either<AppError, void>> updateSubject(SubjectModel subject);

  Future<Either<AppError, void>> syncAddSubjects();
  Future<Either<AppError, void>> syncDeleteSubjects();
  Future<Either<AppError, void>> syncUpdatedSubjects();
}
