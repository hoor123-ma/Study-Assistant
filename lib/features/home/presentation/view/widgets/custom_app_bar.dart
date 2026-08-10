import 'package:flutter/material.dart' hide ThemeMode;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/theme/controller/theme_cubit.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/custom_icon.dart';
import 'package:study_assistant/features/home/presentation/view/widgets/study_progress.dart';

class CustomHomeAppBar extends StatelessWidget {
  const CustomHomeAppBar({super.key, required this.userName});

  final String userName;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: MediaQuery.of(context).size.height * .4 * .1,
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Hello, $userName 👋", style: AppStyles.whiteTitle1),
                      Text(
                        "Let's make today productive",
                        style: AppStyles.whiteSubTitle1,
                      ),
                    ],
                  ),
                  const Spacer(),
                  buildThemeIcon(),
                ],
              ),
            ),
            const StudyProgress(),
          ],
        ),
      ),
    );
  }

  BlocBuilder<ThemeCubit, ThemeState> buildThemeIcon() {
    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {
        final cubit = context.read<ThemeCubit>();

        final currentTheme = state is ChangeThemeState
            ? state.theme
            : cubit.currentTheme;

        return CustomIcon(
          backgroundColor: Color(0xff946bf8),
          iconColor: AppColors.accentLight,
          icon: currentTheme == ThemeModeState.dark
              ? Icons.light_mode_outlined
              : Icons.dark_mode_outlined,
          onTap: () {
            cubit.setTheme(
              currentTheme == ThemeModeState.dark
                  ? ThemeModeState.light
                  : ThemeModeState.dark,
            );
          },
        );
      },
    );
  }
}
