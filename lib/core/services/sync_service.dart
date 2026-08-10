// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';

import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

import 'package:study_assistant/features/subjects/data/repos/subject_repo.dart';
import 'package:study_assistant/features/timer/data/repos/pomodoro_session_repo.dart';

class SyncService {
  final SubjectRepo subjectRepo;
  final PomodoroSessionRepo pomodoroSessionRepo;
  final internetConnection = InternetConnection();
  late final StreamSubscription<InternetStatus> listener;
  SyncService({required this.subjectRepo, required this.pomodoroSessionRepo});
  void startSync() {
    listener = internetConnection.onStatusChange.listen((
      InternetStatus status,
    ) async {
      if (status == InternetStatus.connected) {
        await subjectRepo.syncAddSubjects();
        await subjectRepo.syncDeleteSubjects();
        await subjectRepo.syncUpdatedSubjects();
        await pomodoroSessionRepo.syncSessions();
      }
    });
  }

  Future<void> syncNow() async {
    if (await internetConnection.hasInternetAccess) {
      await subjectRepo.syncAddSubjects();
      await subjectRepo.syncDeleteSubjects();
      await subjectRepo.syncUpdatedSubjects();
      await pomodoroSessionRepo.syncSessions();
    }
  }

  void disposeSync() {
    listener.cancel();
    internetConnection.dispose();
  }
}
