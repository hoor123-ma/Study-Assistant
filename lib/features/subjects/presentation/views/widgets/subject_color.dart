import 'package:flutter/material.dart';
import 'package:study_assistant/core/utils/app_colors.dart';

class SubjectColorsSelection extends StatelessWidget {
  final Color color;
  final bool isSelected;
  final void Function()? onTap;
  const SubjectColorsSelection({
    super.key,
    required this.color,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          border: isSelected
              ? Border.all(color: Colors.grey.shade700, width: 2)
              : null,
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }
}
