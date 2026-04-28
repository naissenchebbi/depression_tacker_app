class MentalSurveyEntry {
  MentalSurveyEntry({
    required this.dayKey,
    required this.answers,
  });

  final String dayKey;

  /// 5 answers, each 0..4 (Jamais -> Toujours).
  final List<int> answers;

  int get total => answers.fold<int>(0, (s, a) => s + a);
}

