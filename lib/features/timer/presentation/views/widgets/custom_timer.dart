import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/features/timer/presentation/controller/timer_cubit/timer_cubit.dart';

class CustomTimer extends StatelessWidget {
  final int remainingSeconds;
  final int totalSeconds;
  final SessionType session;
  const CustomTimer({
    super.key,
    required this.remainingSeconds,
    required this.totalSeconds,
    required this.session,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.backgroundLight,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Stack(
        children: [
          SizedBox(
            width: 200,
            height: 200,
            child: CircularProgressIndicator(
              value: remainingSeconds / totalSeconds,
              color: Colors.grey.shade200,
              backgroundColor: AppColors.purple500,
              strokeWidth: 4,
            ),
          ),
          Positioned(
            top: 60,
            left: 45,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  formatTime(remainingSeconds),
                  style: AppStyles.blackTitle1.copyWith(fontSize: 45),
                ),
                Text(
                  session == SessionType.pomodoro ? "FOCUS TIME" : "BREAK TIME",
                  style: AppStyles.greySubTitle2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String formatTime(int seconds) {
  final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
  final secs = (seconds % 60).toString().padLeft(2, '0');

  return "$minutes:$secs";
}
