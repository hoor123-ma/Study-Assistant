// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/custom_app_bar.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/core/widgets/custom_icon.dart';
import 'package:study_assistant/core/widgets/custom_text_button.dart';
import 'package:study_assistant/features/timer/presentation/controller/timer_cubit/timer_cubit.dart';
import 'package:study_assistant/features/timer/presentation/views/widgets/action_buttons.dart';
import 'package:study_assistant/features/timer/presentation/views/widgets/custom_timer.dart';
import 'package:study_assistant/features/timer/presentation/views/widgets/session_buttons.dart';

class TimerView extends StatelessWidget {
  const TimerView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomAppBar(
            title: "Pomodoro Timer",
            subTitel: "Stay focused, stay productive",
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: BlocBuilder<TimerCubit, TimerState>(
              builder: (context, state) {
                return Column(
                  children: [
                    SessionSelectionButtons(sessionType: state.sessionType),
                    SizedBox(height: 20),
                    CustomTimer(
                      remainingSeconds: state.remainingSeconds,
                      totalSeconds: state.totalSeconds,
                      session: state.sessionType,
                    ),
                    SizedBox(height: 20),
                    ActionButtons(timerStatus: state.timerStatus),
                    SizedBox(height: 20),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              "Focus Mode Tips",
                              style: AppStyles.blackSubTitle.copyWith(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              "• Eliminate all distractions",
                              style: AppStyles.greySubTitle1,
                            ),
                            SizedBox(height: 2),
                            Text(
                              "• Focus on one task at a time",
                              style: AppStyles.greySubTitle1,
                            ),
                            SizedBox(height: 2),
                            Text(
                              "• Keep your phone on silen",
                              style: AppStyles.greySubTitle1,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
