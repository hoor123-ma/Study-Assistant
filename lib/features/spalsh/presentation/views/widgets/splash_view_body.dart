import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:study_assistant/core/helpers/app_navigation_helper.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_router.dart';
import 'package:study_assistant/core/utils/functions/startup_fuctions.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';
import 'package:study_assistant/features/on_boarding/presentation/views/on_boarding_view.dart';
import 'package:study_assistant/features/spalsh/presentation/views/widgets/animated_text.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF9333EA), Color(0xFFA855F7), Color(0xFF4F46E5)],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Spacer(flex: 2),
                AnimatedText(),
                Spacer(flex: 1),
                CustomButton(
                  onPressed: () {
                    AppNavigationHelper.handleStartup(context);
                  },
                  backgroundColor: AppColors.cardLight,
                  text: "Get Started",
                  textColor: AppColors.primaryLight,
                ),
                Spacer(flex: 2),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
