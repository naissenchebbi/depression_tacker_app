class DailyJournalEntry {
  DailyJournalEntry({
    required this.dayKey,
    required this.studyHours,
    required this.sleepHours,
    required this.stress,
  });

  /// A stable YYYY-MM-DD key in local time.
  final String dayKey;
  final double studyHours; // 0..16
  final double sleepHours; // 0..12
  final int stress; // 0..10

  DailyJournalEntry copyWith({
    String? dayKey,
    double? studyHours,
    double? sleepHours,
    int? stress,
  }) {
    return DailyJournalEntry(
      dayKey: dayKey ?? this.dayKey,
      studyHours: studyHours ?? this.studyHours,
      sleepHours: sleepHours ?? this.sleepHours,
      stress: stress ?? this.stress,
    );
  }
}

