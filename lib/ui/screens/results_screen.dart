import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../data/storage_service.dart';
import '../../domain/date_utils.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final journals = StorageService.instance.getAllJournals();
    final surveys = StorageService.instance.getAllSurveys();

    final lastJournals = journals.length <= 7 ? journals : journals.sublist(journals.length - 7);
    final lastSurveys = surveys.length <= 7 ? surveys : surveys.sublist(surveys.length - 7);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('Résultats', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Stress (7 derniers jours)', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 220,
                  child: _StressLineChart(
                    keys: lastJournals.map((e) => e.dayKey).toList(),
                    values: lastJournals.map((e) => e.stress.toDouble()).toList(),
                  ),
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
                Text('Sommeil (7 derniers jours)', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 220,
                  child: _SleepBarChart(
                    keys: lastJournals.map((e) => e.dayKey).toList(),
                    values: lastJournals.map((e) => e.sleepHours).toList(),
                  ),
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
                Text('Score questionnaire (7 derniers jours)', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),
                SizedBox(
                  height: 220,
                  child: _SurveyLineChart(
                    keys: lastSurveys.map((e) => e.dayKey).toList(),
                    values: lastSurveys.map((e) => e.total.toDouble()).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Astuce: commence par remplir le Journal et le Questionnaire chaque jour. Les graphiques se rempliront automatiquement.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}

class _StressLineChart extends StatelessWidget {
  const _StressLineChart({required this.keys, required this.values});
  final List<String> keys;
  final List<double> values;

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) return const Center(child: Text('Pas encore de données.'));

    final scheme = Theme.of(context).colorScheme;
    final spots = List.generate(values.length, (i) => FlSpot(i.toDouble(), values[i]));

    return LineChart(
      LineChartData(
        minY: 0,
        maxY: 10,
        gridData: const FlGridData(show: true),
        borderData: FlBorderData(show: false),
        titlesData: _titles(context, keys),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            barWidth: 3,
            color: scheme.primary,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(show: true, color: scheme.primary.withValues(alpha: 0.15)),
          ),
        ],
      ),
    );
  }
}

class _SurveyLineChart extends StatelessWidget {
  const _SurveyLineChart({required this.keys, required this.values});
  final List<String> keys;
  final List<double> values;

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) return const Center(child: Text('Pas encore de données.'));

    final scheme = Theme.of(context).colorScheme;
    final spots = List.generate(values.length, (i) => FlSpot(i.toDouble(), values[i]));

    return LineChart(
      LineChartData(
        minY: 0,
        maxY: 20,
        gridData: const FlGridData(show: true),
        borderData: FlBorderData(show: false),
        titlesData: _titles(context, keys),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            barWidth: 3,
            color: scheme.tertiary,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(show: true, color: scheme.tertiary.withValues(alpha: 0.15)),
          ),
        ],
      ),
    );
  }
}

class _SleepBarChart extends StatelessWidget {
  const _SleepBarChart({required this.keys, required this.values});
  final List<String> keys;
  final List<double> values;

  @override
  Widget build(BuildContext context) {
    if (values.isEmpty) return const Center(child: Text('Pas encore de données.'));

    final scheme = Theme.of(context).colorScheme;

    final groups = List.generate(values.length, (i) {
      return BarChartGroupData(
        x: i,
        barRods: [
          BarChartRodData(
            toY: values[i],
            width: 14,
            borderRadius: BorderRadius.circular(6),
            color: scheme.secondary,
          ),
        ],
      );
    });

    return BarChart(
      BarChartData(
        maxY: 12,
        minY: 0,
        gridData: const FlGridData(show: true),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 34,
              getTitlesWidget: (v, meta) => Text(v.toInt().toString(), style: Theme.of(context).textTheme.bodySmall),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              getTitlesWidget: (v, meta) {
                final idx = v.toInt();
                if (idx < 0 || idx >= keys.length) return const SizedBox.shrink();
                final dt = dateFromDayKey(keys[idx]);
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text('${dt.day}/${dt.month}', style: Theme.of(context).textTheme.bodySmall),
                );
              },
            ),
          ),
        ),
        barGroups: groups,
      ),
    );
  }
}

FlTitlesData _titles(BuildContext context, List<String> keys) {
  return FlTitlesData(
    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    leftTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 34,
        getTitlesWidget: (v, meta) => Text(v.toInt().toString(), style: Theme.of(context).textTheme.bodySmall),
      ),
    ),
    bottomTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 28,
        getTitlesWidget: (v, meta) {
          final idx = v.toInt();
          if (idx < 0 || idx >= keys.length) return const SizedBox.shrink();
          final dt = dateFromDayKey(keys[idx]);
          return Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text('${dt.day}/${dt.month}', style: Theme.of(context).textTheme.bodySmall),
          );
        },
      ),
    ),
  );
}

