// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:async';
import 'dart:ui';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:meta/meta.dart';
import 'package:study_assistant/core/consts/cache_keys.dart';
import 'package:study_assistant/core/utils/service_locator.dart';
import 'package:study_assistant/features/timer/data/models/pomodoro_session_model.dart';

import 'package:study_assistant/features/timer/data/repos/pomodoro_session_repo.dart';
import 'package:study_assistant/features/timer/presentation/controller/pomodorocubit/pomodorocubit_cubit.dart';
import 'package:uuid/uuid.dart';
import 'package:uuid/v4.dart';

part 'timer_state.dart';

class TimerCubit extends Cubit<TimerState> {
  Timer? timer;
  final PomodoroSessionRepo pomodoroSessionRepo;
  final PomodoroCubit _pomodoroCubit;
  final VoidCallback onSessionCompleted;
  TimerCubit({
    required this.pomodoroSessionRepo,
    required PomodoroCubit pomodoroCubit,
    required this.onSessionCompleted,
  }) : _pomodoroCubit = pomodoroCubit,
       super(
         TimerState(
           remainingSeconds: 25 * 60,
           totalSeconds: 25 * 60,
           timerStatus: TimerStatus.initial,
           sessionType: SessionType.pomodoro,
         ),
       );

  void selectSessionType(SessionType type) {
    switch (type) {
      case SessionType.pomodoro:
        timer?.cancel();
        emit(
          state.copyWith(
            sessionType: type,
            totalSeconds: 25 * 60,
            remainingSeconds: 25 * 60,
            timerStatus: TimerStatus.initial,
          ),
        );
        break;
      case SessionType.shortBreak:
        timer?.cancel();
        emit(
          state.copyWith(
            sessionType: type,
            totalSeconds: 5 * 60,
            remainingSeconds: 5 * 60,
            timerStatus: TimerStatus.initial,
          ),
        );
        break;
    }
  }

  void start() {
    if (state.timerStatus == TimerStatus.running) return;
    timer?.cancel();
    timer = null;
    emit(state.copyWith(timerStatus: TimerStatus.running));
    timer = Timer.periodic((const Duration(seconds: 1)), (t) async {
      if (state.remainingSeconds == 0) {
        timer?.cancel();
        timer = null;
        if (state.sessionType == SessionType.pomodoro) {
          await pomodoroSessionRepo.addSession(
            PomodoroSessionModel(
              id: Uuid().v4(),
              completedAt: DateTime.now(),
              isSynced: false,
              uId: currentUserId,
            ),
          );
          print("count = ${_pomodoroCubit.state.pomodoroSessionsNum}");
          await _pomodoroCubit.getSessionsCount();
        }
        onSessionCompleted.call();
        emit(
          state.copyWith(
            remainingSeconds: 0,
            timerStatus: TimerStatus.completed,
          ),
        );

        Future.delayed(const Duration(seconds: 1), () {
          reset();
        });
      } else {
        emit(state.copyWith(remainingSeconds: state.remainingSeconds - 1));
      }
    });
  }

  void pause() {
    timer?.cancel();
    timer = null;
    emit(state.copyWith(timerStatus: TimerStatus.paused));
  }

  void resume() {
    if (state.timerStatus != TimerStatus.paused) return;
    start();
  }

  void reset() {
    timer?.cancel();
    timer = null;
    emit(
      state.copyWith(
        remainingSeconds: state.totalSeconds,
        timerStatus: TimerStatus.initial,
      ),
    );
  }

  @override
  Future<void> close() {
    timer?.cancel();
    return super.close();
  }
}
