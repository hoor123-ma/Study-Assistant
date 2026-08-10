import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:study_assistant/core/utils/app_styles.dart';

class StatisticsCard extends StatelessWidget {
  final String title;
  final String subTitle;
  final IconData icon;
  final Color iconColor;
  final Color iconBackgroudColor;
  const StatisticsCard({
    super.key,
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.iconBackgroudColor,
    required this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: iconBackgroudColor,
              ),
              padding: EdgeInsets.all(10),
              child: Icon(icon, color: iconColor, size: 18),
            ),
            Text(title, style: AppStyles.blackTitle3),
            SizedBox(height: 5),
            Text(subTitle, style: AppStyles.greySubTitle2),
          ],
        ),
      ),
    );
  }
}
