import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/consts/tips.dart';
import 'package:study_assistant/features/home/data/tip_model.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';

import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/core/widgets/custom_icon.dart';
import 'package:study_assistant/core/widgets/custom_text_button.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/custom_app_bar.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/daily_tips.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/empty_subjects.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/no_subject_section.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/progress_overview.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/quick_actions.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/subjects_section.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/suubject_item.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/getallsubjects/getallsubjects_cubit.dart';

class HomeViewBody extends StatelessWidget {
  final UserModel user;
  const HomeViewBody({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomHomeAppBar(userName: user.name),
          SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              children: [
                QuickActions(),
                SizedBox(height: 20),
                HomeSubjectSection(),
                SizedBox(height: 20),
                DailyTips(tip: randomTip),
                SizedBox(height: 10),
                BlocBuilder<GetAllSubjectsCubit, GetallsubjectsState>(
                  builder: (context, state) {
                    if (state is GetAllSubjectsFailure) {
                      return Center(child: Text(state.errMessage));
                    }
                    if (state is GetAllSubjectsSuccess) {
                      final int activeSubjects = state.subjects.length;
                      final int tasksDone = state.subjects.fold(0, (
                        sum,
                        subject,
                      ) {
                        return sum + subject.completedTasks;
                      });
                      return ProgressOverview(
                        activeSubjects: activeSubjects,
                        tasksDone: tasksDone,
                      );
                    }
                    return Container();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HomeSubjectSection extends StatelessWidget {
  const HomeSubjectSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAllSubjectsCubit, GetallsubjectsState>(
      builder: (context, state) {
        if (state is GetAllSubjectsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is GetAllSubjectsFailure) {
          return Center(child: Text(state.errMessage));
        }

        if (state is GetAllSubjectsSuccess) {
          if (state.subjects.isEmpty) {
            return const NosubjectSection();
          }

          return SubjectsSection(subjects: state.subjects);
        }

        return Container();
      },
    );
  }
}
