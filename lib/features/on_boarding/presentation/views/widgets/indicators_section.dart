import 'package:flutter/material.dart';
import 'package:study_assistant/features/on_boarding/presentation/views/widgets/custom_indicator.dart';

class IndicatorsSection extends StatelessWidget {
  const IndicatorsSection({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomInducators(isActive: 0 == currentIndex),
        SizedBox(width: 2),
        CustomInducators(isActive: 1 == currentIndex),
        SizedBox(width: 2),
        CustomInducators(isActive: 2 == currentIndex),
      ],
    );
  }
}
