import 'package:dart_either/dart_either.dart';
import 'package:study_assistant/core/utils/error/app_error.dart';
import 'package:study_assistant/features/timer/data/models/pomodoro_session_model.dart';

abstract class PomodoroSessionRepo {
  Future<Either<AppError, void>> addSession(
    PomodoroSessionModel pomodoroSession,
  );
  Future<Either<AppError, int>> getSessionsCount();
  Future<Either<AppError, void>> syncSessions();
}
