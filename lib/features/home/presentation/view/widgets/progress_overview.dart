import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';

class ProgressOverview extends StatelessWidget {
  final int activeSubjects;
  final int tasksDone;
  const ProgressOverview({
    super.key,
    required this.activeSubjects,
    required this.tasksDone,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomCard(
            icon: Icons.track_changes,
            iconBackgroundColor: Color.fromARGB(199, 150, 224, 188),
            progress: tasksDone,
            title: "Tasks DoneToday",
            iconColor: Colors.green,
          ),
        ),
        SizedBox(width: 5),
        Expanded(
          child: CustomCard(
            icon: Icons.menu_book_rounded,
            iconBackgroundColor: const Color.fromARGB(255, 134, 190, 236),
            progress: activeSubjects,
            title: "Active Subjects",
            iconColor: const Color.fromARGB(255, 1, 102, 185),
          ),
        ),
      ],
    );
  }
}

class CustomCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroundColor;
  final int progress;
  final String title;
  const CustomCard({
    super.key,
    required this.icon,
    required this.iconBackgroundColor,
    required this.progress,
    required this.title,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardLight,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: iconBackgroundColor,
              ),
              padding: EdgeInsets.all(6),
              child: Icon(icon, color: iconColor, size: 25),
            ),
            SizedBox(height: 12),
            Text(
              progress.toString(),
              style: AppStyles.blackSubTitle.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 3),
            Text(title, style: AppStyles.greySubTitle2),
          ],
        ),
      ),
    );
  }
}
