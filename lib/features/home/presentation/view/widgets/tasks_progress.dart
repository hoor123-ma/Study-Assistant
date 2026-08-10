import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/utils/functions/calculate_tasks_progress.dart';
import 'package:study_assistant/features/subjects/presentation/controllers/getallsubjects/getallsubjects_cubit.dart';

class TasksProgress extends StatelessWidget {
  const TasksProgress({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAllSubjectsCubit, GetallsubjectsState>(
      builder: (context, state) {
        if (state is GetAllSubjectsFailure) {
          return Text(
            "Couldn't load progress",
            style: AppStyles.whiteSubTitle2,
          );
        }
        if (state is GetAllSubjectsLoading) {
          return const Center(
            child: SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        }
        if (state is GetAllSubjectsSuccess) {
          double progress = getStudyProgress(state.subjects);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Task progress", style: AppStyles.whiteSubTitle1),
              SizedBox(height: 2),
              LinearProgressIndicator(
                borderRadius: BorderRadius.circular(10),
                value: progress,
                minHeight: 7,
                backgroundColor: AppColors.purple400,
                color: AppColors.backgroundLight,
              ),
              SizedBox(height: 5),
              Text(
                "${(progress * 100).toStringAsFixed(0)}% of tasks done",
                style: AppStyles.whiteSubTitle2,
              ),
            ],
          );
        }
        return SizedBox();
      },
    );
  }
}
