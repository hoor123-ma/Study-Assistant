import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/features/auth/data/models/user_model.dart';
import 'package:study_assistant/features/home/presentation/view/home_view.dart';
import 'package:study_assistant/features/home/presentation/view/tip_view.dart';
import 'package:study_assistant/features/mian_layout/data/controller/navigation_cubit.dart';
import 'package:study_assistant/features/statistics/presentation/views/statistics_view.dart';
import 'package:study_assistant/features/subjects/presentation/views/subject_view.dart';
import 'package:study_assistant/features/subjects/presentation/views/widgets/add_subject_buttom_sheet.dart';
import 'package:study_assistant/features/statistics/presentation/controller/statistics_cubit.dart';
import 'package:study_assistant/features/timer/presentation/views/timer_view.dart';

class MainLayout extends StatelessWidget {
  final UserModel user;

  const MainLayout({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      HomeView(user: user),
      SubjectView(),
      TimerView(),

      StatisticsView(),
      TipsView(),
    ];

    return BlocBuilder<NavigationCubit, int>(
      builder: (context, state) {
        return Scaffold(
          floatingActionButton: state == 1
              ? FloatingActionButton(
                  onPressed: () {
                    buildBottomSheet(context);
                  },
                  backgroundColor: AppColors.purple500,
                  child: const Icon(Icons.add, color: Colors.white),
                )
              : null,
          floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
          body: IndexedStack(index: state, children: pages),
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: Colors.white,
            currentIndex: state,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: AppColors.purple500,
            unselectedItemColor: Colors.grey,
            onTap: (index) {
              context.read<NavigationCubit>().changeTap(index);
              if (index == 3) {
                context.read<StatisticsCubit>().getStatistics();
              }
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.menu_book_outlined),
                activeIcon: Icon(Icons.menu_book),
                label: 'Subjects',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.timer_outlined),
                activeIcon: Icon(Icons.timer),
                label: 'Timer',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bar_chart_outlined),
                activeIcon: Icon(Icons.bar_chart),
                label: 'Stats',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.lightbulb_outline),
                activeIcon: Icon(Icons.lightbulb),
                label: 'Tips',
              ),
            ],
          ),
        );
      },
    );
  }
}

Future<dynamic> buildBottomSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.backgroundLight,
    builder: (context) {
      return const AddSubjectButtomSheet();
    },
  );
}

class CustomFloatingActionButton extends StatefulWidget {
  const CustomFloatingActionButton({super.key});

  @override
  State<CustomFloatingActionButton> createState() =>
      _CustomFloatingActionButtonState();
}

class _CustomFloatingActionButtonState
    extends State<CustomFloatingActionButton> {
  bool isVisible = false;
  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: isVisible ? 1 : 0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutBack,
      child: AnimatedOpacity(
        opacity: isVisible ? 1 : 0,
        duration: const Duration(milliseconds: 250),
        child: FloatingActionButton(
          onPressed: () async {
            await buildBottomSheet(context);
          },
          backgroundColor: AppColors.purple500,
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}
