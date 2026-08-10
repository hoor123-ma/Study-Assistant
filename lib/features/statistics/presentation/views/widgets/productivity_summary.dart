import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/features/statistics/data/models/daily_study_time.dart';
import 'package:study_assistant/features/statistics/presentation/controller/statistics_cubit.dart';

class ProductivitySummary extends StatelessWidget {
  final StatisticsSuccess _statisticsSuccess;
  const ProductivitySummary({
    super.key,
    required StatisticsSuccess statisticsSuccess,
  }) : _statisticsSuccess = statisticsSuccess;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text("Productivity Summary", style: AppStyles.blackSubTitle),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Text("Tasks Completed", style: AppStyles.greySubTitle1),
                      Spacer(),
                      Text(
                        _statisticsSuccess.completedTasks > 0
                            ? "${_statisticsSuccess.completedTasks} Tasks"
                            : "${_statisticsSuccess.completedTasks} Task",
                      ),
                    ],
                  ),

                  SizedBox(height: 8),
                  Row(
                    children: [
                      Text("Focus Sessions", style: AppStyles.greySubTitle1),
                      Spacer(),
                      Text(
                        "${calculateFocusSessions(_statisticsSuccess.dialyStudtyime).toStringAsFixed(0)} Sessions",
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Text("Most Productive", style: AppStyles.greySubTitle1),
                      Spacer(),
                      Text(
                        "${calculteMostProductiveDay(_statisticsSuccess.dialyStudtyime)} 🔥",
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          Card(
            color: Colors.deepOrangeAccent,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.deepOrange.shade200,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(Icons.trending_up, color: Colors.deepOrange),
                    ),
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Great Progress!",
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 5),
                      Text(
                        _statisticsSuccess.weeklyStudyChangePercentage == 100.0
                            ? "You've studied more than last week\nKeep it up!"
                            : "You've studied ${_statisticsSuccess.weeklyStudyChangePercentage.toStringAsFixed(0)}% more than last week\nKeep it up!",
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

double calculateFocusSessions(List<DailyStudyTime> dailyStudtTime) {
  double sessions = 0;
  for (DailyStudyTime studyTime in dailyStudtTime) {
    sessions += studyTime.duration.inMinutes / 25;
  }
  return sessions;
}

String calculteMostProductiveDay(List<DailyStudyTime> dailyStudtTime) {
  int largestTime = 0;
  int mostProductiveDay = 0;
  for (DailyStudyTime studyTime in dailyStudtTime) {
    if (studyTime.duration.inMinutes > largestTime) {
      largestTime = studyTime.duration.inMinutes;
      mostProductiveDay = studyTime.date.weekday;
    }
  }
  return getDayWeek(mostProductiveDay);
}

String getDayWeek(int index) {
  switch (index) {
    case DateTime.monday:
      return "Monday";
    case DateTime.tuesday:
      return "Tuesday";
    case DateTime.wednesday:
      return "Wednesday";
    case DateTime.thursday:
      return "Thursday";
    case DateTime.friday:
      return "Friday";
    case DateTime.saturday:
      return "Saturday";
    case DateTime.sunday:
      return "Sunday";
    default:
      return "";
  }
}
