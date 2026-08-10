import 'package:flutter/material.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';

class HomeSubjectItem extends StatelessWidget {
  final SubjectModel subject;
  const HomeSubjectItem({super.key, required this.subject});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardLight,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Color(subject.colorValue),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(subject.emoji),
            ),
            SizedBox(height: 8),
            Text(subject.name, style: AppStyles.blackSubTitle),

            Text(
              "${subject.totalTasks - subject.completedTasks} pending tasks",
              style: AppStyles.greySubTitle2,
            ),
          ],
        ),
      ),
    );
  }
}
