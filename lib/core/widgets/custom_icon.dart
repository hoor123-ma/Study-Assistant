import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_colors.dart';

class CustomIcon extends StatelessWidget {
  final void Function()? onTap;
  final IconData? icon;
  final double? size;
  final Color backgroundColor;
  final Color iconColor;
  const CustomIcon({
    super.key,
    required this.onTap,
    required this.icon,
    this.size,
    required this.backgroundColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          shape: BoxShape.circle,

          color: backgroundColor,
        ),
        child: Icon(icon, color: iconColor, size: size),
      ),
    );
  }
}
