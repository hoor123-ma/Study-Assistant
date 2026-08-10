import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_assistant/core/services/auth_service.dart';
import 'package:study_assistant/core/utils/service_locator.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';
import 'package:study_assistant/features/auth/data/repos/auth/auth_repo.dart';
import 'package:study_assistant/features/auth/data/repos/auth/auth_repo_imp.dart';
import 'package:study_assistant/features/auth/presentation/view_models/reset_pass/reset_pass_cubit.dart';
import 'package:study_assistant/features/auth/presentation/view_models/signin/signin_cubit.dart';
import 'package:study_assistant/features/auth/presentation/view_models/signup/signup_cubit.dart';
import 'package:study_assistant/features/auth/presentation/views/login_view.dart';
import 'package:study_assistant/features/auth/presentation/views/reset_pass_view.dart';
import 'package:study_assistant/features/auth/presentation/views/signUp_view.dart';
import 'package:study_assistant/features/home/presentation/view/home_view.dart';
import 'package:study_assistant/features/mian_layout/data/controller/navigation_cubit.dart';
import 'package:study_assistant/features/mian_layout/presentation/main_layout.dart';
import 'package:study_assistant/features/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:study_assistant/features/spalsh/presentation/views/spalsh_view.dart';
import 'package:study_assistant/features/subjects/data/repos/subject_repo.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/addsubject/addsubject_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/deletesubject/deletesubject_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/updatesubject/updatesubject_cubit.dart';
import 'package:study_assistant/features/subjects/presentation/views/subject_view.dart';
import 'package:study_assistant/features/timer/data/repos/pomodoro_session_repo_imp.dart';
import 'package:study_assistant/features/timer/presentation/controller/timer_cubit/timer_cubit.dart';
import 'package:study_assistant/features/timer/presentation/views/timer_view.dart';

abstract class AppRouter {
  static const String mainLayoutRoute = '/mainLayout';
  static const String onBoardingRoute = '/onBoaringView';
  static const String loginRoute = '/loginView';
  static const String signUpRoute = '/signUpView';
  static const String resetPassRoute = '/resetPassView';
  static const String homeRoute = '/homeView';
  static const String subjectRoute = '/subjectView';
  static const String timerRoute = '/timerView';

  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => SplashView()),
      GoRoute(
        path: onBoardingRoute,
        builder: (context, state) => OnBoardingScreen(),
      ),
      GoRoute(
        path: loginRoute,
        builder: (context, state) => BlocProvider(
          create: (context) => SigninCubit(authRepo: getIt.get<AuthRepo>()),
          child: LoginScreen(),
        ),
      ),
      GoRoute(
        path: signUpRoute,
        builder: (context, state) => BlocProvider(
          create: (context) => SignupCubit(authRepo: getIt.get<AuthRepo>()),
          child: SignUpScreen(),
        ),
      ),
      GoRoute(
        path: resetPassRoute,
        builder: (context, state) => BlocProvider(
          create: (context) => ResetPassCubit(authRepo: getIt.get<AuthRepo>()),
          child: ResetPassView(),
        ),
      ),
      GoRoute(
        path: mainLayoutRoute,
        builder: (context, state) => BlocProvider(
          create: (context) => NavigationCubit(),
          child: MainLayout(user: state.extra as UserModel),
        ),
      ),
      GoRoute(
        path: homeRoute,
        builder: (context, state) => HomeView(user: state.extra as UserModel),
      ),
      GoRoute(
        path: subjectRoute,
        builder: (context, state) => MultiBlocProvider(
          providers: [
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
                  UpdatesubjectCubit(subjectRepo: getIt<SubjectRepo>()),
            ),
          ],
          child: SubjectView(),
        ),
      ),
    ],
  );
}
