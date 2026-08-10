import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_assistant/core/consts/navigation_indexes.dart';

import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/custom_icon.dart';
import 'package:study_assistant/core/widgets/custom_text_button.dart';
import 'package:study_assistant/features/home/data/tip_model.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/tip.dart';
import 'package:study_assistant/features/mian_layout/data/controller/navigation_cubit.dart';

class DailyTips extends StatelessWidget {
  final TipModel tip;
  const DailyTips({super.key, required this.tip});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Daily Tip", style: AppStyles.blackSubTitle),
        SizedBox(height: 10),
        Tip(tip: tip),
        CustomTextButton(
          text: "More tips →",
          color: AppColors.purple500,
          onPressed: () {
            context.read<NavigationCubit>().changeTap(tipsIndex);
          },
        ),
      ],
    );
  }
}
