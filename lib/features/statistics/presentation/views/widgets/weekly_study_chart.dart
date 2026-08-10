// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';

import 'package:study_assistant/features/statistics/data/models/daily_study_time.dart';

class WeeklyStudyChart extends StatelessWidget {
  final List<DailyStudyTime> dialyStudyTime;
  const WeeklyStudyChart({super.key, required this.dialyStudyTime});

  @override
  Widget build(BuildContext context) {
    final double maxHours = getMaxHours(dialyStudyTime);

    final double interval = calculateInterval(maxHours);

    final double maxY = ((maxHours / interval).ceil() + 1) * interval;
    const List<String> days = [
      "",
      "Mon",
      "Tue",
      "Wed",
      "Thu",
      "Fri",
      "Sat",
      "Sun",
    ];

    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.only(
          top: 20,
          bottom: 20,
          left: 15,
          right: 25,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Weekly Study Hours", style: AppStyles.blackSubTitle),
            SizedBox(height: 20),
            Expanded(
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(
                    show: true,
                    border: Border(
                      top: BorderSide.none,
                      right: BorderSide.none,
                      left: BorderSide(color: Colors.grey.shade300),
                      bottom: BorderSide(color: Colors.grey.shade300),
                    ),
                  ),
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (group) {
                        return AppColors.purple500;
                      },
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          "${days[group.x]}\n${(rod.toY * 60).toStringAsFixed(0)} m",
                          TextStyle(color: Colors.white),
                        );
                      },
                    ),
                  ),
                  gridData: FlGridData(
                    drawVerticalLine: false,
                    horizontalInterval: interval,
                  ),
                  maxY: maxY,
                  alignment: BarChartAlignment.spaceAround,
                  barGroups: getBarGroups(dialyStudyTime),
                  titlesData: FlTitlesData(
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        interval: interval,
                        showTitles: true,
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) {
                          return Text("${value.toStringAsFixed(0)}h");
                        },
                      ),
                    ),
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(days[value.toInt()]),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

double getMaxHours(List<DailyStudyTime> dailyStudyTime) {
  double maxHours = 0;

  for (final day in dailyStudyTime) {
    final hours = day.duration.inMinutes / 60.0;

    if (hours > maxHours) {
      maxHours = hours;
    }
  }

  return maxHours;
}

double calculateInterval(double maxHours) {
  if (maxHours <= 5) {
    return 1;
  } else if (maxHours <= 10) {
    return 2;
  } else if (maxHours <= 20) {
    return 5;
  } else {
    return 10;
  }
}

List<BarChartGroupData> getBarGroups(List<DailyStudyTime> dialystudyTime) {
  List<BarChartGroupData> barGroups = dialystudyTime.map((e) {
    return BarChartGroupData(
      x: e.date.weekday,
      barRods: [
        BarChartRodData(
          width: 20,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(10),
            bottom: Radius.circular(0),
          ),
          toY: e.duration.inMinutes / 60.0,
          color: AppColors.purple500,
        ),
      ],
    );
  }).toList();
  return barGroups;
}
