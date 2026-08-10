import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:study_assistant/features/statistics/data/repos/statistics_repo.dart';
import 'package:study_assistant/features/statistics/presentation/controller/statistics_cubit.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/core/services/cache/hive_service.dart';
import 'package:study_assistant/core/services/cache/shared_prefrence_services.dart';
import 'package:study_assistant/core/services/sync_service.dart';
import 'package:study_assistant/core/theme/controller/theme_cubit.dart';
import 'package:study_assistant/core/theme/dark_theme.dart';
import 'package:study_assistant/core/theme/light_theme.dart';
import 'package:study_assistant/core/utils/app_router.dart';
import 'package:study_assistant/core/utils/service_locator.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';
import 'package:study_assistant/features/subjects/data/models/task_model.dart';
import 'package:study_assistant/features/subjects/data/repos/subject_repo.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/addsubject/addsubject_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/deletesubject/deletesubject_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/getallsubjects/getallsubjects_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/updatesubject/updatesubject_cubit.dart';
import 'package:study_assistant/features/timer/data/models/pomodoro_session_model.dart';
import 'package:study_assistant/features/timer/data/repos/pomodoro_session_repo.dart';
import 'package:study_assistant/features/timer/data/repos/pomodoro_session_repo_imp.dart';
import 'package:study_assistant/features/timer/presentation/controller/pomodorocubit/pomodorocubit_cubit.dart';
import 'package:study_assistant/features/timer/presentation/controller/timer_cubit/timer_cubit.dart';
import 'package:study_assistant/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init();
  Hive.registerAdapter(UserModelAdapter());
  Hive.registerAdapter(TaskModelAdapter());
  Hive.registerAdapter(SubjectModelAdapter());
  Hive.registerAdapter(PomodoroSessionModelAdapter());
  await setupServiceLocator();
  await SharedPreferencesService.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await getIt<SyncService>().syncNow();
  getIt<SyncService>().startSync();
  runApp(const StudyAssistant());
}

class StudyAssistant extends StatelessWidget {
  const StudyAssistant({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeCubit()..loadTheme()),
        BlocProvider(
          create: (context) =>
              GetAllSubjectsCubit(subjectRepo: getIt<SubjectRepo>()),
        ),
        BlocProvider(
          create: (context) =>
              UpdatesubjectCubit(subjectRepo: getIt<SubjectRepo>()),
        ),
        BlocProvider(
          create: (context) =>
              AddSubjectCubit(subjectRepo: getIt<SubjectRepo>()),
        ),
        BlocProvider(
          create: (context) =>
              DeletesubjectCubit(subjectRepo: getIt<SubjectRepo>()),
        ),
        BlocProvider(
          create: (context) =>
              StatisticsCubit(statisticsRepo: getIt<StatisticsRepo>()),
        ),
        BlocProvider(
          create: (context) => TimerCubit(
            pomodoroSessionRepo: getIt<PomodoroSessionRepo>(),
            pomodoroCubit: getIt<PomodoroCubit>(),
            onSessionCompleted: () {
              context.read<StatisticsCubit>().getStatistics();
            },
          ),
        ),

        BlocProvider.value(value: getIt<PomodoroCubit>()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          final cubit = context.read<ThemeCubit>();
          return MaterialApp.router(
            theme: lightTheme,
            darkTheme: darkTheme,
            themeMode: cubit.getTheme(),
            routerConfig: AppRouter.router,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
