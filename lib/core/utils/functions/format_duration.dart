String formatDuration(Duration duration) {
  final hours = duration.inHours;
  final minutes = duration.inMinutes % 60;

  if (hours == 0) {
    return "$minutes min";
  }

  if (minutes == 0) {
    return "$hours h";
  }

  return "$hours h $minutes min";
}
