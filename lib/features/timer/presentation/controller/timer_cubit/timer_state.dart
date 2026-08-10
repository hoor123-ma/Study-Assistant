part of 'timer_cubit.dart';

enum TimerStatus { initial, running, paused, completed }

enum SessionType { pomodoro, shortBreak }

class TimerState {
  final int remainingSeconds;
  final int totalSeconds;
  final TimerStatus timerStatus;
  final SessionType sessionType;

  TimerState({
    required this.remainingSeconds,
    required this.totalSeconds,
    required this.timerStatus,
    required this.sessionType,
  });
  TimerState copyWith({
    int? remainingSeconds,
    int? totalSeconds,
    TimerStatus? timerStatus,
    SessionType? sessionType,
    String? errMessage,
  }) {
    return TimerState(
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      totalSeconds: totalSeconds ?? this.totalSeconds,
      timerStatus: timerStatus ?? this.timerStatus,
      sessionType: sessionType ?? this.sessionType,
    );
  }
}
