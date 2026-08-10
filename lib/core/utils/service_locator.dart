import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/core/consts/collection_consts.dart';

import 'package:study_assistant/core/services/auth_service.dart';
import 'package:study_assistant/core/services/cache/hive_service.dart';
import 'package:study_assistant/core/services/internet_connection_service.dart';
import 'package:study_assistant/core/services/cache/shared_prefrence_services.dart';
import 'package:study_assistant/core/services/firestore_service.dart';
import 'package:study_assistant/core/services/sync_service.dart';
import 'package:study_assistant/features/auth/data/repos/auth/auth_repo.dart';
import 'package:study_assistant/features/auth/data/repos/auth/auth_repo_imp.dart';
import 'package:study_assistant/features/auth/data/repos/users/user_repo.dart';
import 'package:study_assistant/features/auth/data/repos/users/user_repo_imp.dart';
import 'package:study_assistant/features/statistics/data/repos/statistics_repo.dart';
import 'package:study_assistant/features/statistics/data/repos/statistics_repo_imp.dart';
import 'package:study_assistant/features/subjects/data/repos/subject_repo.dart';
import 'package:study_assistant/features/subjects/data/repos/subject_repo_imp.dart';
import 'package:study_assistant/features/timer/data/repos/pomodoro_session_repo.dart';
import 'package:study_assistant/features/timer/data/repos/pomodoro_session_repo_imp.dart';
import 'package:study_assistant/features/timer/presentation/controller/pomodorocubit/pomodorocubit_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  final hiveService = HiveService();

  await Future.wait([
    hiveService.openBox(userBox),
    hiveService.openBox(subjectBox),
    hiveService.openBox(deletedSubjectsBox),
    hiveService.openBox(pomodoroSessionsBox),
  ]);
  getIt.registerLazySingleton<InternetConnectionService>(
    () => InternetConnectionService(internetConnection: InternetConnection()),
  );
  getIt.registerLazySingleton<SyncService>(
    () => SyncService(
      subjectRepo: getIt<SubjectRepo>(),
      pomodoroSessionRepo: getIt<PomodoroSessionRepo>(),
    ),
  );

  getIt.registerLazySingleton<HiveService>(() => hiveService);
  getIt.registerLazySingleton<AuthService>(() => AuthService());
  getIt.registerLazySingleton<SharedPreferencesService>(
    () => SharedPreferencesService(),
  );
  getIt.registerLazySingleton<FirestoreService>(() => FirestoreService());
  getIt.registerLazySingleton<UserRepo>(
    () => UserRepoImp(
      firestoreService: getIt<FirestoreService>(),
      hiveService: getIt<HiveService>(),
      sharedPrefrence: getIt<SharedPreferencesService>(),
    ),
  );
  getIt.registerLazySingleton<AuthRepo>(
    () => AuthRepoImp(
      authService: getIt.get<AuthService>(),
      userRepo: getIt<UserRepo>(),
    ),
  );

  getIt.registerLazySingleton<SubjectRepo>(() {
    return SubjectRepoImp(
      hiveService: getIt<HiveService>(),
      firestoreService: getIt<FirestoreService>(),
      internetConnection: getIt<InternetConnectionService>(),
    );
  });
  getIt.registerLazySingleton<PomodoroSessionRepo>(() {
    return PomodoroSessionRepoImp(
      hiveService: getIt<HiveService>(),
      firestoreService: getIt<FirestoreService>(),
      internetConnectionService: getIt<InternetConnectionService>(),
    );
  });
  getIt.registerLazySingleton<StatisticsRepo>(() {
    return StatisticsRepoImp(hiveService: getIt<HiveService>());
  });

  getIt.registerLazySingleton<PomodoroCubit>(
    () => PomodoroCubit(pomodoroSessionRepo: getIt<PomodoroSessionRepo>()),
  );
}
