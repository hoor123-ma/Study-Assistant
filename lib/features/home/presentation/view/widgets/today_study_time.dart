import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/utils/functions/calculate_study_time.dart';
import 'package:study_assistant/core/widgets/custom_icon.dart';
import 'package:study_assistant/features/timer/presentation/controller/pomodorocubit/pomodorocubit_cubit.dart';

class TodayStudyTime extends StatelessWidget {
  const TodayStudyTime({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PomodoroCubit, PomodorocubitState>(
      builder: (context, state) {
        // if (state.pomodoroSessionsNum == 0) {
        //   return CircularProgressIndicator();
        // }
        return Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Total study time", style: AppStyles.whiteSubTitle1),
                Text(
                  getStudyTime(state.pomodoroSessionsNum),
                  style: AppStyles.whiteTitle2,
                ),
              ],
            ),
            Spacer(),
            CustomIcon(
              onTap: () {},
              icon: Icons.access_time,
              backgroundColor: Color(0xff946bf8),
              iconColor: AppColors.accentLight,
            ),
          ],
        );
      },
    );
  }
}
