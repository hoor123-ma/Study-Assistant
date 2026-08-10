import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/custom_icon.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/custom_app_bar.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/home_view_body.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/quick_actions.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/getallsubjects/getallsubjects_cubit.dart';
import 'package:study_assistant/features/timer/presentation/controller/pomodorocubit/pomodorocubit_cubit.dart';

class HomeView extends StatefulWidget {
  final UserModel user;
  const HomeView({super.key, required this.user});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<GetAllSubjectsCubit>(
      context,
    ).getAllSubject(widget.user.uid);
    context.read<PomodoroCubit>().getSessionsCount();
  }

  @override
  Widget build(BuildContext context) {
    return HomeViewBody(user: widget.user);
  }
}
