import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:study_assistant/features/statistics/data/models/daily_study_time.dart';
import 'package:study_assistant/features/statistics/data/repos/statistics_repo.dart';

part 'statistics_state.dart';

class StatisticsCubit extends Cubit<StatisticsState> {
  final StatisticsRepo _statisticsRepo;
  StatisticsCubit({required StatisticsRepo statisticsRepo})
    : _statisticsRepo = statisticsRepo,
      super(StatisticsInitial());
  void getStatistics() async {
    emit(StatisticsLoaading());
    try {
      final Duration studyTimeAverage = await _statisticsRepo
          .getStudyTimeAverage();
      final weeklyStudyTime = await _statisticsRepo.getTotalWeeklyStudyTime();
      final int completedTasks = await _statisticsRepo.getTotalCompletedTasks();
      final List<DailyStudyTime> dialyStudyTime = await _statisticsRepo
          .getStudyTimeForWeek();
      double weeklyStudyChangePercentage = await _statisticsRepo
          .getWeeklyStudyChangePercentage();
      emit(
        StatisticsSuccess(
          weeklyStudyTime: weeklyStudyTime,
          studyTimeAverage: studyTimeAverage,
          completedTasks: completedTasks,
          dialyStudtyime: dialyStudyTime,
          weeklyStudyChangePercentage: weeklyStudyChangePercentage,
        ),
      );
    } catch (e) {
      emit(StatisticsFailure(errMessage: e.toString()));
    }
  }
}
