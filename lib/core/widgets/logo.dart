// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:study_assistant/core/utils/app_colors.dart';

class Logo extends StatelessWidget {
  final double iconSize;
  final Color backgroundColor;
  final Color iconColor;
  const Logo({
    super.key,
    required this.iconSize,
    required this.backgroundColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Icon(Icons.school_outlined, size: iconSize, color: iconColor),
    );
  }
}
