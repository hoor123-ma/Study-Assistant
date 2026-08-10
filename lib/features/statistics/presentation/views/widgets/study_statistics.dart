import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:study_assistant/features/statistics/presentation/controller/statistics_cubit.dart';
import 'package:study_assistant/features/statistics/presentation/views/widgets/statistics_card.dart';

class StudyStatistics extends StatelessWidget {
  final StatisticsSuccess statisticsSuccess;

  const StudyStatistics({super.key, required this.statisticsSuccess});

  @override
  Widget build(BuildContext context) {
    final cards = [
      StatisticsCard(
        title: statisticsSuccess.weeklyStudyTime.inHours == 0
            ? "${statisticsSuccess.weeklyStudyTime.inMinutes} m"
            : "${statisticsSuccess.weeklyStudyTime.inHours} h",
        subTitle: "This Week",
        icon: Icons.calendar_today,
        iconColor: Colors.blue,
        iconBackgroudColor: Colors.blue.shade50,
      ),
      StatisticsCard(
        title: "${statisticsSuccess.completedTasks}",
        subTitle: "Task Completion",
        icon: Icons.task_alt,
        iconColor: Colors.green,
        iconBackgroudColor: Colors.green.shade100,
      ),

      StatisticsCard(
        title: "${statisticsSuccess.studyTimeAverage.inMinutes} min",
        subTitle: "Daily Average",

        icon: Icons.timer_outlined,
        iconColor: Colors.orange,
        iconBackgroudColor: Colors.orange.shade100,
      ),

      StatisticsCard(
        title: statisticsSuccess.weeklyStudyChangePercentage > 0
            ? "+ ${statisticsSuccess.weeklyStudyChangePercentage.toStringAsFixed(0)}"
            : "0",
        subTitle: "vs Last Week",
        icon: Icons.trending_up,
        iconColor: Colors.purple,
        iconBackgroudColor: Colors.purple.shade100,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 12,
        childAspectRatio: 1.38,
      ),
      itemCount: cards.length,
      itemBuilder: (context, index) {
        return cards[index];
      },
    );
  }
}
