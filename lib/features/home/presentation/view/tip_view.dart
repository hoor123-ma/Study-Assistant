import 'package:flutter/material.dart';
import 'package:study_assistant/core/consts/tips.dart';
import 'package:study_assistant/core/widgets/custom_app_bar.dart';
import 'package:study_assistant/features/home/data/tip_model.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/tip.dart';

class TipsView extends StatelessWidget {
  const TipsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomAppBar(
            title: "Daily Study Tips",
            subTitel: "Learn effective study strategies",
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: 10,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Tip(tip: tips[index]),
              );
            },
          ),
        ],
      ),
    );
  }
}
