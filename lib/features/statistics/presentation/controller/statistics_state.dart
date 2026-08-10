// ignore_for_file: public_member_api_docs, sort_constructors_first
part of 'statistics_cubit.dart';

@immutable
abstract class StatisticsState {}

class StatisticsInitial extends StatisticsState {}

class StatisticsLoaading extends StatisticsState {}

class StatisticsFailure extends StatisticsState {
  final String errMessage;

  StatisticsFailure({required this.errMessage});
}

class StatisticsSuccess extends StatisticsState {
  final Duration weeklyStudyTime;
  final Duration studyTimeAverage;
  final int completedTasks;
  final List<DailyStudyTime> dialyStudtyime;
  final double weeklyStudyChangePercentage;
  StatisticsSuccess({
    required this.weeklyStudyTime,
    required this.studyTimeAverage,
    required this.completedTasks,
    required this.dialyStudtyime,
    required this.weeklyStudyChangePercentage,
  });
}
