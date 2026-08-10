import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/tasks_progress.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/today_study_time.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/getallsubjects/getallsubjects_cubit.dart';
import 'package:study_assistant/features/timer/presentation/controller/pomodorocubit/pomodorocubit_cubit.dart';

class StudyProgress extends StatelessWidget {
  const StudyProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        gradient: AppColors.secondaryGradient,
        border: Border.all(color: AppColors.accentLight, width: .5),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: BlocBuilder<GetAllSubjectsCubit, GetallsubjectsState>(
          builder: (context, state) {
            return BlocBuilder<PomodoroCubit, PomodorocubitState>(
              builder: (context, state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TodayStudyTime(),
                    SizedBox(height: 5),
                    TasksProgress(),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}
