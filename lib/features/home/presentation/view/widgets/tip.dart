import 'package:flutter/material.dart';

import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/custom_icon.dart';
import 'package:study_assistant/core/widgets/custom_text_button.dart';
import 'package:study_assistant/features/home/data/tip_model.dart';

class Tip extends StatelessWidget {
  final TipModel tip;

  const Tip({super.key, required this.tip});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomIcon(
              onTap: () {},
              icon: tip.icon,
              backgroundColor: AppColors.purple200,
              iconColor: AppColors.purple500,
            ),
            SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tip.title,
                    style: AppStyles.blackSubTitle.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    tip.subTitle,
                    style: AppStyles.greySubTitle2,
                    softWrap: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
