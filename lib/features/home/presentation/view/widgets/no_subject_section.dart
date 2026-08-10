import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/consts/navigation_indexes.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/core/widgets/custom_icon.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/empty_subjects.dart';
import 'package:study_assistant/features/mian_layout/data/controller/navigation_cubit.dart';

class NosubjectSection extends StatelessWidget {
  const NosubjectSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text("Subjects", style: AppStyles.blackSubTitle),
        SizedBox(height: 10),
        EmptySubjects(backgroundColor: AppColors.mutedLight),
        CustomButton(
          onPressed: () =>
              context.read<NavigationCubit>().changeTap(subjectsIndex),
          text: "+ Add subject",
          backgroundColor: AppColors.purple600,
          textColor: AppColors.cardLight,
        ),
      ],
    );
  }
}
