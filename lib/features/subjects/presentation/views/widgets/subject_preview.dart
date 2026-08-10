import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_styles.dart';

class SubjectPreview extends StatelessWidget {
  final String titel;
  final String icon;
  final Color color;
  const SubjectPreview({
    super.key,
    required this.titel,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(icon),
        ),
        SizedBox(width: 8),
        Column(
          children: [
            Text(
              titel,
              style: AppStyles.blackSubTitle.copyWith(
                fontWeight: FontWeight.w400,
              ),
            ),
            Text("0 tasks · 0% complete", style: AppStyles.greySubTitle2),
          ],
        ),
      ],
    );
  }
}
