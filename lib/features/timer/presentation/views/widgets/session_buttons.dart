import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/features/timer/presentation/controller/timer_cubit/timer_cubit.dart';

class SessionSelectionButtons extends StatelessWidget {
  final SessionType sessionType;
  const SessionSelectionButtons({super.key, required this.sessionType});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomButton(
            onPressed: () {
              context.read<TimerCubit>().selectSessionType(
                SessionType.pomodoro,
              );
            },
            text: "Focus",
            backgroundColor: sessionType == SessionType.pomodoro
                ? AppColors.purple500
                : AppColors.purple100,
            textColor: sessionType == SessionType.pomodoro
                ? Colors.white
                : AppColors.purple500,
          ),
        ),
        SizedBox(width: 20),
        Expanded(
          child: CustomButton(
            onPressed: () {
              context.read<TimerCubit>().selectSessionType(
                SessionType.shortBreak,
              );
            },
            text: "Break",
            backgroundColor: sessionType == SessionType.shortBreak
                ? AppColors.purple600
                : AppColors.purple100,
            textColor: sessionType == SessionType.shortBreak
                ? Colors.white
                : AppColors.purple600,
          ),
        ),
      ],
    );
  }
}
