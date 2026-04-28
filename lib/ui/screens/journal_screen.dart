import 'package:flutter/material.dart';

import '../../data/models/daily_journal_entry.dart';
import '../../data/storage_service.dart';
import '../../domain/date_utils.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  late String _dayKey;
  double _studyHours = 4;
  double _sleepHours = 7.5;
  double _stress = 4;

  @override
  void initState() {
    super.initState();
    _dayKey = dayKeyFromDate(DateTime.now());
    final existing = StorageService.instance.getJournal(_dayKey);
    if (existing != null) {
      _studyHours = existing.studyHours;
      _sleepHours = existing.sleepHours;
      _stress = existing.stress.toDouble();
    }
  }

  Future<void> _save() async {
    final entry = DailyJournalEntry(
      dayKey: _dayKey,
      studyHours: _studyHours,
      sleepHours: _sleepHours,
      stress: _stress.round(),
    );
    await StorageService.instance.putJournal(entry);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Journal sauvegardé.')));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Journal quotidien', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text(_dayKey, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _SliderTile(
                  title: 'Heures d’étude',
                  valueText: '${_studyHours.toStringAsFixed(1)} h',
                  child: Slider(
                    min: 0,
                    max: 16,
                    divisions: 32,
                    value: _studyHours,
                    onChanged: (v) => setState(() => _studyHours = v),
                  ),
                ),
                const SizedBox(height: 8),
                _SliderTile(
                  title: 'Sommeil',
                  valueText: '${_sleepHours.toStringAsFixed(1)} h',
                  child: Slider(
                    min: 0,
                    max: 12,
                    divisions: 24,
                    value: _sleepHours,
                    onChanged: (v) => setState(() => _sleepHours = v),
                  ),
                ),
                const SizedBox(height: 8),
                _SliderTile(
                  title: 'Stress',
                  valueText: '${_stress.round()}/10',
                  child: Slider(
                    min: 0,
                    max: 10,
                    divisions: 10,
                    value: _stress,
                    onChanged: (v) => setState(() => _stress = v),
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: _save,
                  icon: const Icon(Icons.save),
                  label: const Text('Sauvegarder'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SliderTile extends StatelessWidget {
  const _SliderTile({
    required this.title,
    required this.valueText,
    required this.child,
  });

  final String title;
  final String valueText;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700))),
            Text(valueText, style: Theme.of(context).textTheme.labelLarge),
          ],
        ),
        child,
      ],
    );
  }
}

