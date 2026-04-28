import 'package:flutter/material.dart';

import '../../data/storage_service.dart';
import '../../domain/date_utils.dart';
import '../../domain/risk_engine.dart';
import '../widgets/risk_gauge.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final todayKey = dayKeyFromDate(DateTime.now());
    final journal = StorageService.instance.getJournal(todayKey);
    final survey = StorageService.instance.getSurvey(todayKey);
    final risk = RiskEngine.compute(journal: journal, survey: survey);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Dashboard', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Aujourd’hui', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                RiskGauge(risk0to100: risk.risk0to100, label: risk.label),
                const SizedBox(height: 8),
                Text(
                  'Ce score est une estimation basée sur ton journal et ton questionnaire. Ce n’est pas un diagnostic médical.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Recommandations', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                ...risk.recommendations.map(
                  (r) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Icon(Icons.check_circle_outline, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Expanded(child: Text(r)),
                      ],
                    ),
                  ),
                ),
                if (risk.recommendations.isEmpty)
                  Text('Remplis le journal et le questionnaire pour obtenir des conseils.'),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

