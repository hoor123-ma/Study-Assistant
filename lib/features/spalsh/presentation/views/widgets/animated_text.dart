import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/logo.dart';

class AnimatedText extends StatefulWidget {
  const AnimatedText({super.key});

  @override
  State<AnimatedText> createState() => _AnimatedTextState();
}

class _AnimatedTextState extends State<AnimatedText>
    with SingleTickerProviderStateMixin {
  late Animation<Offset> _position;
  late AnimationController _animationController;
  late Animation<double> _opacity;
  @override
  void initState() {
    _initAnimation();
    super.initState();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _position,
        child: Column(
          children: [
            Logo(
              backgroundColor: AppColors.cardLight,
              iconColor: AppColors.primaryLight,
              iconSize: 50,
            ),
            SizedBox(height: 10),
            Text(
              "StudyMate",
              style: AppStyles.blackTitle1.copyWith(color: AppColors.cardLight),
            ),
            Text("Your Smart Study Companion", style: AppStyles.whiteSubTitle1),
          ],
        ),
      ),
    );
  }

  void _initAnimation() {
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1200),
    );
    _position = Tween<Offset>(begin: Offset(0, 0.3), end: Offset(0, 0)).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
    _opacity = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }
}
