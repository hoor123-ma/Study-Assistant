import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/consts/navigation_indexes.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/custom_text_button.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/suubject_item.dart';
import 'package:study_assistant/features/mian_layout/data/controller/navigation_cubit.dart';

class SubjectsSection extends StatelessWidget {
  final List<SubjectModel> subjects;
  const SubjectsSection({super.key, required this.subjects});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text("Subjects", style: AppStyles.blackSubTitle),
            Spacer(),
            CustomTextButton(
              text: "View All",
              color: AppColors.purple500,
              onPressed: () {
                context.read<NavigationCubit>().changeTap(subjectsIndex);
              },
            ),
          ],
        ),
        GridView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.2,
            crossAxisSpacing: 5,
            mainAxisSpacing: 2,
          ),
          itemBuilder: (context, index) {
            return HomeSubjectItem(subject: subjects[index]);
          },
          itemCount: subjects.length > 4 ? 4 : subjects.length,
        ),
      ],
    );
  }
}
