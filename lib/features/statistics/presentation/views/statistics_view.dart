import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_assistant/core/utils/app_styles.dart';
import 'package:study_assistant/core/widgets/custom_app_bar.dart';

import 'package:study_assistant/features/statistics/presentation/controller/statistics_cubit.dart';
import 'package:study_assistant/features/statistics/presentation/views/widgets/productivity_summary.dart';
import 'package:study_assistant/features/statistics/presentation/views/widgets/statistics_card.dart';
import 'package:study_assistant/features/statistics/presentation/views/widgets/study_statistics.dart';
import 'package:study_assistant/features/statistics/presentation/views/widgets/weekly_study_chart.dart';

class StatisticsView extends StatelessWidget {
  const StatisticsView({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomAppBar(
            title: "Statistics",
            subTitel: "Track your learning progress",
          ),
          BlocBuilder<StatisticsCubit, StatisticsState>(
            builder: (context, state) {
              if (state is StatisticsLoaading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is StatisticsFailure) {
                return Center(child: Text(state.errMessage));
              }

              if (state is StatisticsSuccess) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      StudyStatistics(statisticsSuccess: state),
                      SizedBox(height: 20),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.4,
                        child: WeeklyStudyChart(
                          dialyStudyTime: state.dialyStudtyime,
                        ),
                      ),
                      SizedBox(height: 20),
                      ProductivitySummary(statisticsSuccess: state),
                    ],
                  ),
                );
              }

              return const SizedBox();
            },
          ),
        ],
      ),
    );
  }
}
