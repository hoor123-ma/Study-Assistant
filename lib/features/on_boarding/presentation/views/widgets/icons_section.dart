import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_router.dart';
import 'package:study_assistant/core/utils/functions/startup_fuctions.dart';
import 'package:study_assistant/core/widgets/custom_button.dart';

class IconsSections extends StatelessWidget {
  const IconsSections({
    super.key,
    required PageController pageController,
    required this.currentIndex,
  }) : _pageController = pageController;

  final PageController _pageController;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (currentIndex != 2) buildSkip(),
        if (currentIndex != 2) SizedBox(width: 10),
        Expanded(
          child: CustomButton(
            onPressed: () async {
              await saveOnBoardingSeen(true);
              if (currentIndex == 2) {
                GoRouter.of(context).pushReplacement(AppRouter.loginRoute);
              } else {
                _pageController.nextPage(
                  duration: Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                );
              }
            },
            text: currentIndex == 2 ? "Get Started" : "Next",
            backgroundColor: AppColors.primaryLight,
            textColor: AppColors.cardLight,
          ),
        ),
      ],
    );
  }

  Expanded buildSkip() {
    return Expanded(
      child: CustomButton(
        onPressed: () {},
        text: "Skip",
        backgroundColor: Colors.transparent,
        textColor: Colors.black,
      ),
    );
  }
}
