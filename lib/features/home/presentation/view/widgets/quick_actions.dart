import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/consts/navigation_indexes.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/custom_icon.dart';
import 'package:study_assistant/features/mian_layout/data/controller/navigation_cubit.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Quick Actions", style: AppStyles.blackSubTitle),
        SizedBox(height: 10),
        GestureDetector(
          onTap: () {
            context.read<NavigationCubit>().changeTap(timerIndex);
          },
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(10),
            ),

            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              child: Row(
                children: [
                  Text("Start Promodoro Session", style: AppStyles.whiteTitle2),
                  Spacer(),
                  CustomIcon(
                    backgroundColor: Color(0xff946bf8),
                    iconColor: AppColors.accentLight,
                    onTap: () {
                      context.read<NavigationCubit>().changeTap(timerIndex);
                    },
                    icon: Icons.play_arrow_outlined,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
