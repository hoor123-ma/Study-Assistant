// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_either/src/dart_either.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/core/consts/collection_consts.dart';
import 'package:study_assistant/core/services/cache/hive_service.dart';
import 'package:study_assistant/core/services/cache/shared_prefrence_services.dart';
import 'package:study_assistant/core/services/firestore_service.dart';
import 'package:study_assistant/core/services/internet_connection_service.dart';
import 'package:study_assistant/core/utils/error/app_error.dart';
import 'package:study_assistant/core/utils/error/firestore_error.dart';
import 'package:study_assistant/core/utils/service_locator.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/features/subjects/data/repos/subject_repo.dart';
import 'package:uuid/uuid.dart';

class SubjectRepoImp extends SubjectRepo {
  final HiveService hiveService;
  final FirestoreService firestoreService;
  final InternetConnectionService internetConnection;

  SubjectRepoImp({
    required this.hiveService,
    required this.firestoreService,
    required this.internetConnection,
  });

  @override
  Future<Either<AppError, void>> addSubject(SubjectModel subject) async {
    try {
      final newSubject = subject.copyWith(
        uId: getIt<SharedPreferencesService>().get(currentUserIdKey).toString(),
        subId: const Uuid().v4(),
        isSynced: false,
      );

      // Save locally first
      await hiveService.set(subjectBox, newSubject.subId, newSubject);

      // Upload immediately if internet is available
      if (await internetConnection.isConnected()) {
        firestoreService.setDoc(
          subjectCollction,
          newSubject.subId,
          newSubject.toJson(),
        );

        await hiveService.set(
          subjectBox,
          newSubject.subId,
          newSubject.copyWith(isSynced: true),
        );
      }

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(FirestoreError.fromFirebaseException(e));
    } catch (e) {
      return Left(AppError(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<AppError, void>> updateSubject(SubjectModel subject) async {
    try {
      final updatedSubject = subject.copyWith(isPendingUpdated: true);

      await hiveService.set(subjectBox, updatedSubject.subId, updatedSubject);

      if (await internetConnection.isConnected()) {
        await firestoreService.setDoc(
          subjectCollction,
          updatedSubject.subId,
          updatedSubject.toJson(),
        );

        await hiveService.set(
          subjectBox,
          updatedSubject.subId,
          updatedSubject.copyWith(isPendingUpdated: false),
        );
      }

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(FirestoreError.fromFirebaseException(e));
    } catch (e) {
      return Left(AppError(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<AppError, void>> deleteSubject(SubjectModel subject) async {
    try {
      await hiveService.delete(subjectBox, subject.subId);

      if (subject.isSynced) {
        if (await internetConnection.isConnected()) {
          await firestoreService.deleteDoc(subjectCollction, subject.subId);
        } else {
          await hiveService.set(
            deletedSubjectsBox,
            subject.subId,
            subject.subId,
          );
        }
      }

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(FirestoreError.fromFirebaseException(e));
    } catch (e) {
      return Left(AppError(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<AppError, List<SubjectModel>>> getSubjects(String uId) async {
    try {
      final localSubjects = hiveService
          .getAll(subjectBox)
          .whereType<SubjectModel>()
          .where((subject) => subject.uId == uId)
          .toList();

      // لو موجودة في Hive
      if (localSubjects.isNotEmpty) {
        return Right(localSubjects);
      }

      // مفيش بيانات محلية
      if (!await internetConnection.isConnected()) {
        return const Right([]);
      }

      // هات من Firestore
      final docs = await firestoreService.getCollectionWhere(
        subjectCollction,
        "uId",
        uId,
      );

      final firestoreSubjects = docs.docs
          .map((e) => SubjectModel.fromJson(e.data()))
          .toList();

      // خزّنها في Hive
      for (final subject in firestoreSubjects) {
        await hiveService.set(
          subjectBox,
          subject.subId,
          subject.copyWith(isSynced: true),
        );
      }

      return Right(firestoreSubjects);
    } catch (e) {
      return Left(AppError(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<AppError, void>> syncAddSubjects() async {
    try {
      final subjects = hiveService.getAll(subjectBox).cast<SubjectModel>();

      for (final subject in subjects) {
        if (!subject.isSynced) {
          await firestoreService.setDoc(
            subjectCollction,
            subject.subId,
            subject.toJson(),
          );

          await hiveService.set(
            subjectBox,
            subject.subId,
            subject.copyWith(isSynced: true),
          );
        }
      }

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(FirestoreError.fromFirebaseException(e));
    } catch (e) {
      return Left(AppError(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<AppError, void>> syncUpdatedSubjects() async {
    try {
      final updatedSubjects = hiveService
          .getAll(subjectBox)
          .cast<SubjectModel>()
          .where((subject) => subject.isPendingUpdated)
          .toList();

      for (final subject in updatedSubjects) {
        await firestoreService.setDoc(
          subjectCollction,
          subject.subId,
          subject.toJson(),
        );

        await hiveService.set(
          subjectBox,
          subject.subId,
          subject.copyWith(isPendingUpdated: false),
        );
      }

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(FirestoreError.fromFirebaseException(e));
    } catch (e) {
      return Left(AppError(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<AppError, void>> syncDeleteSubjects() async {
    try {
      final deletedSubjects = hiveService
          .getAll(deletedSubjectsBox)
          .cast<String>();

      for (final subjectId in deletedSubjects) {
        await firestoreService.deleteDoc(subjectCollction, subjectId);

        await hiveService.delete(deletedSubjectsBox, subjectId);
      }

      return const Right(null);
    } on FirebaseException catch (e) {
      return Left(FirestoreError.fromFirebaseException(e));
    } catch (e) {
      return Left(AppError(errorMsg: e.toString()));
    }
  }
}
