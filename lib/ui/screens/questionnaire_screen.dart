import 'package:flutter/material.dart';

import '../../data/models/mental_survey_entry.dart';
import '../../data/storage_service.dart';
import '../../domain/date_utils.dart';

class QuestionnaireScreen extends StatefulWidget {
  const QuestionnaireScreen({super.key});

  @override
  State<QuestionnaireScreen> createState() => _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
  late String _dayKey;
  final _answers = List<int>.filled(5, 0);

  static const _options = [
    'Jamais',
    'Rarement',
    'Parfois',
    'Souvent',
    'Toujours',
  ];

  static const _questions = [
    'Ces derniers jours, je me suis senti(e) triste ou abattu(e).',
    'J’ai perdu de l’intérêt ou du plaisir dans mes activités.',
    'J’ai eu du mal à me concentrer pendant les cours/études.',
    'Je me suis senti(e) épuisé(e) ou sans énergie.',
    'Je me suis senti(e) anxieux(se) ou submergé(e).',
  ];

  @override
  void initState() {
    super.initState();
    _dayKey = dayKeyFromDate(DateTime.now());
    final existing = StorageService.instance.getSurvey(_dayKey);
    if (existing != null && existing.answers.length == 5) {
      for (var i = 0; i < 5; i++) {
        _answers[i] = existing.answers[i];
      }
    }
  }

  Future<void> _save() async {
    final entry = MentalSurveyEntry(dayKey: _dayKey, answers: List<int>.from(_answers));
    await StorageService.instance.putSurvey(entry);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Questionnaire sauvegardé.')));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final total = _answers.fold<int>(0, (s, a) => s + a);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Questionnaire', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text('5 questions • $_dayKey', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Score questionnaire: $total/20', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text('Réponds honnêtement. Tu peux modifier et resauvegarder plus tard.', style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ...List.generate(5, (i) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Question ${i + 1}', style: Theme.of(context).textTheme.labelLarge),
                    const SizedBox(height: 6),
                    Text(_questions[i], style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: List.generate(_options.length, (o) {
                        final selected = _answers[i] == o;
                        return ChoiceChip(
                          label: Text(_options[o]),
                          selected: selected,
                          onSelected: (_) => setState(() => _answers[i] = o),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
        FilledButton.icon(
          onPressed: _save,
          icon: const Icon(Icons.save),
          label: const Text('Sauvegarder'),
        ),
      ],
    );
  }
}

