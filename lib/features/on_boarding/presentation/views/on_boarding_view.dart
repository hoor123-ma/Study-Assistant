import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/features/on_boarding/presentation/views/widgets/icons_section.dart';
import 'package:study_assistant/features/on_boarding/presentation/views/widgets/indicators_section.dart';
import 'package:study_assistant/features/on_boarding/presentation/views/widgets/on_boarding_body.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (value) {
                  setState(() {
                    currentIndex = value;
                  });
                },
                children: [
                  OnBoardingBody(
                    iconBackgroundcolor: AppColors.primaryLight,
                    icon: Icons.track_changes,
                    title: "Stay Focused",
                    subTitle:
                        "Use the Pomodoro technique to maintain \n deep focus and boost your productivity",
                  ),
                  OnBoardingBody(
                    iconBackgroundcolor: AppColors.primaryLight,
                    icon: Icons.calendar_today,
                    title: "Plan Your Study",
                    subTitle:
                        "Organize your subjects and tasks to stay \n on top of your learning goals",
                  ),
                  OnBoardingBody(
                    title: "Track Progress",
                    subTitle:
                        "Monitor your study time and see your \n productivity grow over time",
                    icon: Icons.moving,
                    iconBackgroundcolor: AppColors.primaryLight,
                  ),
                ],
              ),
            ),
            IndicatorsSection(currentIndex: currentIndex),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: IconsSections(
                pageController: _pageController,
                currentIndex: currentIndex,
              ),
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
