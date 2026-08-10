import 'package:dart_either/dart_either.dart';
import 'package:study_assistant/core/utils/error/app_error.dart';
import 'package:study_assistant/features/statistics/data/models/daily_study_time.dart';

abstract class StatisticsRepo {
  Future<Duration> getTotalWeeklyStudyTime();
  Future<int> getTotalCompletedTasks();
  Future<Duration> getStudyTimeAverage();
  Future<List<DailyStudyTime>> getStudyTimeForWeek();
  Future<double> getWeeklyStudyChangePercentage();
}
