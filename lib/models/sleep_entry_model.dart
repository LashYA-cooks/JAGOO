class SleepEntry {
  final DateTime bedTime;
  final DateTime wakeTime;

  SleepEntry({required this.bedTime, required this.wakeTime});

  Duration get duration => wakeTime.difference(bedTime);

  double get hours => duration.inMinutes / 60.0;

  String get feedback {
    final h = hours;
    if (h < 4) return "🚨 Severely sleep deprived! Aim for 7–9 hours.";
    if (h < 6) return "😴 Not enough sleep. Try going to bed earlier.";
    if (h < 7) return "🙂 Almost there! Just a little more rest needed.";
    if (h <= 9) return "✅ Great sleep! You're well rested.";
    return "😅 You overslept a bit. Try to keep a consistent schedule.";
  }
}