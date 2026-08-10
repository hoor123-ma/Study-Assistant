import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/core/services/cache/hive_service.dart';
import 'package:study_assistant/core/services/firestore_service.dart';
import 'package:study_assistant/core/services/internet_connection_service.dart';
import 'package:study_assistant/core/utils/functions/get_start_of_week.dart';
import 'package:study_assistant/features/statistics/data/models/daily_study_time.dart';
import 'package:study_assistant/features/statistics/data/repos/statistics_repo.dart';
import 'package:study_assistant/features/subjects/data/models/subject_model.dart';
import 'package:study_assistant/features/timer/data/models/pomodoro_session_model.dart';

class StatisticsRepoImp extends StatisticsRepo {
  final HiveService _hiveService;

  static const int _pomodoroSessionMinutes = 25;

  StatisticsRepoImp({required HiveService hiveService})
    : _hiveService = hiveService;

  @override
  Future<List<DailyStudyTime>> getStudyTimeForWeek() async {
    final startOfWeek = getStartOfWeek(DateTime.now());
    final endOfWeek = startOfWeek.add(const Duration(days: 7));

    final sessionsOfWeek = await _getWeeklySessions(startOfWeek, endOfWeek);

    final dailyStudyTime = _calculateDailyStudyTime(
      startOfWeek,
      sessionsOfWeek,
    );

    return dailyStudyTime;
  }

  @override
  Future<Duration> getTotalWeeklyStudyTime() async {
    final startOfWeek = getStartOfWeek(DateTime.now());
    final endOfWeek = startOfWeek.add(const Duration(days: 7));

    final sessionsOfWeek = await _getWeeklySessions(startOfWeek, endOfWeek);
    return Duration(minutes: sessionsOfWeek.length * _pomodoroSessionMinutes);
  }

  Future<List<PomodoroSessionModel>> _getWeeklySessions(
    DateTime startOfWeek,
    DateTime endOfWeek,
  ) async {
    return _hiveService
        .getAll(pomodoroSessionsBox)
        .cast<PomodoroSessionModel>()
        .where(
          (session) =>
              session.uId == currentUserId &&
              !session.completedAt.isBefore(startOfWeek) &&
              session.completedAt.isBefore(endOfWeek),
        )
        .toList();
  }

  List<DailyStudyTime> _calculateDailyStudyTime(
    DateTime startOfWeek,
    List<PomodoroSessionModel> sessions,
  ) {
    final dailyStudyTime = <DailyStudyTime>[];

    for (int i = 0; i < 7; i++) {
      final currentDay = startOfWeek.add(Duration(days: i));
      final nextDay = currentDay.add(const Duration(days: 1));

      final sessionsCount = sessions
          .where(
            (session) =>
                !session.completedAt.isBefore(currentDay) &&
                session.completedAt.isBefore(nextDay),
          )
          .length;

      dailyStudyTime.add(
        DailyStudyTime(
          date: currentDay,
          duration: Duration(minutes: sessionsCount * _pomodoroSessionMinutes),
        ),
      );
    }

    return dailyStudyTime;
  }

  @override
  Future<Duration> getStudyTimeAverage() async {
    final studyTimeForWeek = await getStudyTimeForWeek();

    Duration totalDuration = Duration.zero;
    for (DailyStudyTime day in studyTimeForWeek) {
      totalDuration += day.duration;
    }
    return Duration(
      minutes: (totalDuration.inMinutes ~/ studyTimeForWeek.length),
    );
  }

  @override
  Future<int> getTotalCompletedTasks() async {
    final subjects = _hiveService.getAll(subjectBox).cast<SubjectModel>();
    final totalUserSubjects = subjects.where((subject) {
      return subject.uId == currentUserId;
    }).toList();
    int totalCompleteTasks = 0;
    for (SubjectModel subject in totalUserSubjects) {
      totalCompleteTasks += subject.completedTasks;
    }
    return totalCompleteTasks;
  }

  @override
  Future<double> getWeeklyStudyChangePercentage() async {
    // الأسبوع الحالي
    final currentStart = getStartOfWeek(DateTime.now());
    final currentEnd = currentStart.add(const Duration(days: 7));

    // الأسبوع السابق
    final previousStart = currentStart.subtract(const Duration(days: 7));
    final previousEnd = currentStart;

    final currentWeekSessions = await _getWeeklySessions(
      currentStart,
      currentEnd,
    );

    final previousWeekSessions = await _getWeeklySessions(
      previousStart,
      previousEnd,
    );

    final currentMinutes = currentWeekSessions.length * _pomodoroSessionMinutes;

    final previousMinutes =
        previousWeekSessions.length * _pomodoroSessionMinutes;

    // لتجنب القسمة على صفر
    if (previousMinutes == 0) {
      return currentMinutes == 0 ? 0 : 100;
    }
    if (currentMinutes == 0) {
      return 0;
    }

    return ((currentMinutes - previousMinutes) / previousMinutes) * 100;
  }
}
