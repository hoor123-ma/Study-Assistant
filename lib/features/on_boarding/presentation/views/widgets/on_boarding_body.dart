import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_styles.dart';

class OnBoardingBody extends StatelessWidget {
  const OnBoardingBody({
    super.key,
    required this.icon,
    required this.iconBackgroundcolor,
    required this.title,
    required this.subTitle,
  });
  final IconData icon;
  final Color iconBackgroundcolor;
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            color: iconBackgroundcolor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 50, color: Colors.white),
        ),
        SizedBox(height: 20),
        Text(title, style: AppStyles.blackTitle2),
        SizedBox(height: 10),
        Text(
          subTitle,
          style: AppStyles.greySubTitle1,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
