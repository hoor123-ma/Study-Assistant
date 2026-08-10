part of 'pomodorocubit_cubit.dart';

@immutable
class PomodorocubitState {
  final int pomodoroSessionsNum;

  const PomodorocubitState({required this.pomodoroSessionsNum});

  PomodorocubitState copyWith({int? pomodoroSessionsNum}) {
    return PomodorocubitState(
      pomodoroSessionsNum: pomodoroSessionsNum ?? this.pomodoroSessionsNum,
    );
  }
}
