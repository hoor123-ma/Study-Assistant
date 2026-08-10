DateTime getStartOfWeek(DateTime date) {
  return DateTime(
    date.year,
    date.month,
    date.day,
  ).subtract(Duration(days: (date.weekday + 1) % 7));
}
