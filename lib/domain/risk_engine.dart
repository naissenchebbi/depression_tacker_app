import '../data/models/daily_journal_entry.dart';
import '../data/models/mental_survey_entry.dart';

class RiskResult {
  RiskResult({
    required this.risk0to100,
    required this.label,
    required this.recommendations,
  });

  final double risk0to100;
  final String label;
  final List<String> recommendations;
}

class RiskEngine {
  static RiskResult compute({
    required DailyJournalEntry? journal,
    required MentalSurveyEntry? survey,
  }) {
    // Simple & explainable heuristic (not a medical diagnosis).
    double score = 0;

    if (survey != null) {
      // total 0..20 -> 0..70
      score += (survey.total / 20.0) * 70.0;
    } else {
      score += 10; // unknown -> small baseline
    }

    if (journal != null) {
      // Sleep: ideal around 7-9. Penalty increases as you deviate.
      final sleep = journal.sleepHours;
      final sleepPenalty = _clamp01(((7.5 - sleep).abs()) / 4.5) * 18.0; // 0..18
      score += sleepPenalty;

      // Stress: 0..10 -> 0..22
      score += (journal.stress / 10.0) * 22.0;

      // Study overload: >8 hours adds a bit
      final overload = (journal.studyHours - 8.0).clamp(0.0, 8.0);
      score += (overload / 8.0) * 8.0; // 0..8
    } else {
      score += 10;
    }

    score = score.clamp(0.0, 100.0);

    final label = switch (score) {
      < 34 => 'Faible',
      < 67 => 'Modéré',
      _ => 'Élevé',
    };

    return RiskResult(
      risk0to100: score,
      label: label,
      recommendations: _recommendations(score, journal, survey),
    );
  }

  static List<String> _recommendations(
    double score,
    DailyJournalEntry? journal,
    MentalSurveyEntry? survey,
  ) {
    final recs = <String>[];

    if (journal != null) {
      if (journal.sleepHours < 7) {
        recs.add('Essaie de viser 7–9h de sommeil (routine fixe + écran réduit le soir).');
      } else if (journal.sleepHours > 10) {
        recs.add('Sommeil très long: garde des horaires réguliers et surveille la fatigue.');
      }

      if (journal.stress >= 7) {
        recs.add('Stress élevé: planifie 10 min/jour de respiration, marche, ou étirements.');
      }

      if (journal.studyHours >= 9) {
        recs.add('Grosse charge d’étude: fais des pauses (Pomodoro 25/5) et fractionne les tâches.');
      }
    }

    if (survey != null) {
      if (survey.total >= 12) {
        recs.add('Ton questionnaire indique une souffrance notable: parle-en à une personne de confiance.');
      }
    } else {
      recs.add('Complète le questionnaire pour affiner le score.');
    }

    if (score >= 67) {
      recs.add('Si tu te sens en danger ou dépassé(e), contacte un professionnel de santé rapidement.');
    } else if (score >= 34) {
      recs.add('Essaie de garder des habitudes stables: sommeil, repas, activités sociales.');
    } else {
      recs.add('Continue tes bonnes habitudes, et observe l’évolution sur plusieurs jours.');
    }

    return recs;
  }

  static double _clamp01(double v) => v.clamp(0.0, 1.0);
}

