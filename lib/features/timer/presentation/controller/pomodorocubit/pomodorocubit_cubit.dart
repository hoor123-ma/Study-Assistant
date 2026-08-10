import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:study_assistant/features/timer/data/repos/pomodoro_session_repo.dart';

part 'pomodorocubit_state.dart';

class PomodoroCubit extends Cubit<PomodorocubitState> {
  final PomodoroSessionRepo _pomodoroSessionRepo;

  PomodoroCubit({required PomodoroSessionRepo pomodoroSessionRepo})
    : _pomodoroSessionRepo = pomodoroSessionRepo,
      super(const PomodorocubitState(pomodoroSessionsNum: 0));

  Future<void> getSessionsCount() async {
    final result = await _pomodoroSessionRepo.getSessionsCount();
print("sessions in cubit = $result");
    result.fold(
      ifLeft: (error) {
        print(error.errorMsg);
      },
      ifRight: (count) {
        emit(state.copyWith(pomodoroSessionsNum: count));
      },
    );
  }

  String getStudyTime() {
    final totalMinutes = state.pomodoroSessionsNum * 25;

    final hours = totalMinutes ~/ 60;
    final minutes = totalMinutes % 60;

    if (hours == 0) {
      return "$minutes m";
    }

    if (minutes == 0) {
      return "$hours h";
    }

    return "$hours h $minutes m";
  }
}
