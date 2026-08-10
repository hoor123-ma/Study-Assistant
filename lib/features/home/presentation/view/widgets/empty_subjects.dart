import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_assistant/core/consts/navigation_indexes.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_router.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/core/widgets/custom_icon.dart';
import 'package:study_assistant/features/mian_layout/data/controller/navigation_cubit.dart';

class EmptySubjects extends StatelessWidget {
  final Color backgroundColor;
  const EmptySubjects({super.key, required this.backgroundColor});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Card(
        color: backgroundColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: Column(
            children: [
              CustomIcon(
                size: 35,
                icon: Icons.book_outlined,
                onTap: () {},
                iconColor: AppColors.purple500,
                backgroundColor: AppColors.purple200,
              ),
              SizedBox(height: 8),
              Text(
                "No Subjects yet",
                style: AppStyles.blackSubTitle.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 5),
              Text(
                "Add your first subject to start tracking your",
                style: AppStyles.greySubTitle1,
              ),
              Text("study sessions and tasks", style: AppStyles.greySubTitle1),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
