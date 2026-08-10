import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dart_either/src/dart_either.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/core/consts/collection_consts.dart';
import 'package:study_assistant/core/services/cache/hive_service.dart';
import 'package:study_assistant/core/services/firestore_service.dart';
import 'package:study_assistant/core/services/internet_connection_service.dart';
import 'package:study_assistant/core/utils/error/app_error.dart';
import 'package:study_assistant/core/utils/error/firestore_error.dart';
import 'package:study_assistant/features/timer/data/models/pomodoro_session_model.dart';
import 'package:study_assistant/features/timer/data/repos/pomodoro_session_repo.dart';

class PomodoroSessionRepoImp implements PomodoroSessionRepo {
  final HiveService hiveService;
  final FirestoreService firestoreService;
  final InternetConnectionService internetConnectionService;

  PomodoroSessionRepoImp({
    required this.hiveService,
    required this.firestoreService,
    required this.internetConnectionService,
  });
  @override
  Future<Either<AppError, void>> addSession(
    PomodoroSessionModel pomodoroSession,
  ) async {
    PomodoroSessionModel newSession = pomodoroSession.copyWith(isSynced: false);
    try {
      await hiveService.set(pomodoroSessionsBox, newSession.id, newSession);

      if (await internetConnectionService.isConnected()) {
        await firestoreService.setDoc(
          sessionCollction,
          newSession.id,
          newSession.copyWith(isSynced: true).toJson(),
        );
        await hiveService.set(
          pomodoroSessionsBox,
          newSession.id,
          newSession.copyWith(isSynced: true),
        );
      }
      return Right(null);
    } catch (e) {
      return Left(AppError(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<AppError, int>> getSessionsCount() async {
    try {
      final now = DateTime.now();

      final localSessions = hiveService
          .getAll(pomodoroSessionsBox)
          .whereType<PomodoroSessionModel>()
          .where(
            (session) =>
                session.uId == currentUserId &&
                session.completedAt.year == now.year &&
                session.completedAt.month == now.month &&
                session.completedAt.day == now.day,
          )
          .toList();

      if (localSessions.isEmpty) {
        if (!await internetConnectionService.isConnected()) {
          return Right(0);
        } else {
          try {
            final docs = await firestoreService.getCollectionWhere(
              sessionCollction,
              "uId",
              currentUserId,
            );
            final sessions = docs.docs
                .map((e) => PomodoroSessionModel.fromJson(e.data()))
                .toList();
            final todaySessions = sessions.where((session) {
              return session.completedAt.year == now.year &&
                  session.completedAt.month == now.month &&
                  session.completedAt.day == now.day;
            }).toList();
            for (PomodoroSessionModel session in sessions) {
              await hiveService.set(
                pomodoroSessionsBox,
                session.id,
                session.copyWith(isSynced: true),
              );
            }

            return Right(todaySessions.length);
          } catch (e) {
            if (e is FirebaseException) {
              return Left(FirestoreError.fromFirebaseException(e));
            } else {
              return Left(AppError(errorMsg: e.toString()));
            }
          }
        }
      } else {
        return Right(localSessions.length);
      }
    } catch (e) {
      return Left(AppError(errorMsg: e.toString()));
    }
  }

  @override
  Future<Either<AppError, void>> syncSessions() async {
    List<PomodoroSessionModel> sessions = hiveService
        .getAll(pomodoroSessionsBox)
        .cast<PomodoroSessionModel>()
        .where((session) => session.uId == currentUserId)
        .toList();

    for (PomodoroSessionModel session in sessions) {
      if (!session.isSynced) {
        try {
          await firestoreService.setDoc(
            sessionCollction,
            session.id,
            session.copyWith(isSynced: true).toJson(),
          );
          await hiveService.set(
            pomodoroSessionsBox,
            session.id,
            session.copyWith(isSynced: true),
          );
        } catch (e) {
          if (e is FirebaseException) {
            return Left(FirestoreError.fromFirebaseException(e));
          } else {
            return Left(AppError(errorMsg: e.toString()));
          }
        }
      }
    }
    return Right(null);
  }
}
