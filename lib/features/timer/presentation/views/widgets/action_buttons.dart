import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/core/widgets/custom_icon.dart';
import 'package:study_assistant/features/timer/presentation/controller/timer_cubit/timer_cubit.dart';

class ActionButtons extends StatelessWidget {
  final TimerStatus timerStatus;
  const ActionButtons({super.key, required this.timerStatus});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 50,
            child: CustomButton(
              onPressed: () {
                if (timerStatus == TimerStatus.initial ||
                    timerStatus == TimerStatus.completed) {
                  context.read<TimerCubit>().start();
                }
                if (timerStatus == TimerStatus.running) {
                  context.read<TimerCubit>().pause();
                }
                if (timerStatus == TimerStatus.paused) {
                  context.read<TimerCubit>().start();
                }
              },
              text:
                  (timerStatus == TimerStatus.initial ||
                      timerStatus == TimerStatus.completed ||
                      timerStatus == TimerStatus.paused)
                  ? "Start"
                  : "Pause",
              backgroundColor: AppColors.purple600,
              textColor: Colors.white,
            ),
          ),
        ),
        SizedBox(width: 5),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(10),
          ),
          child: CustomIcon(
            onTap: () {
              context.read<TimerCubit>().reset();
            },
            icon: Icons.restore_rounded,
            backgroundColor: Colors.white,
            iconColor: Colors.black,
          ),
        ),
      ],
    );
  }
}
