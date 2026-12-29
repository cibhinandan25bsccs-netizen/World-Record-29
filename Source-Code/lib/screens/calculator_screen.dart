import 'package:material_ui/material_ui.dart';

import '../utils/treat_calculator.dart';
import '../widgets/common_widgets.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key, required this.onOpenGuide});

  final VoidCallback onOpenGuide;

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  double _dailyCalories = 600;
  double _treatSharePercent = 10;
  double _kcalPerTreat = 4;
  int _sessionsPerDay = 2;

  TreatBudget get _budget => TreatBudget(
        dailyCaloriesKcal: _dailyCalories,
        treatSharePercent: _treatSharePercent,
        kcalPerTreat: _kcalPerTreat,
        sessionsPerDay: _sessionsPerDay,
      );

  void _reset() {
    setState(() {
      _dailyCalories = 600;
      _treatSharePercent = 10;
      _kcalPerTreat = 4;
      _sessionsPerDay = 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TrainTailPage(
      icon: Icons.calculate,
      title: 'Training treat calculator',
      subtitle: 'Balance daily calories, treat size, and sessions per day',
      trailing: const TagPill(label: '10% GUIDE'),
      children: [
        ResponsiveGrid(
          maxColumns: 2,
          minItemWidth: 360,
          spacing: 20,
          children: [
            _buildInputsCard(context),
            _buildResultsColumn(context),
          ],
        ),
      ],
    );
  }

  Widget _buildInputsCard(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return TrainTailCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Dog & treat setup', style: textTheme.titleLarge),
          const SizedBox(height: 6),
          Text(
            'Adjust the sliders and chips — results update instantly on this device.',
            style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 22),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              Text('Daily calories', style: textTheme.titleMedium),
              TagPill(label: '${_dailyCalories.round()} kcal'),
            ],
          ),
          Slider(
            value: _dailyCalories,
            min: 200,
            max: 1600,
            divisions: 28,
            label: '${_dailyCalories.round()} kcal',
            onChanged: (value) => setState(() => _dailyCalories = value),
          ),
          Text(
            'Typical daily energy need. Use your veterinarian\'s target if your dog has one.',
            style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              Text('Treat share of calories', style: textTheme.titleMedium),
              TagPill(label: '${_treatSharePercent.round()}%'),
            ],
          ),
          Slider(
            value: _treatSharePercent,
            min: 5,
            max: 20,
            divisions: 15,
            label: '${_treatSharePercent.round()}%',
            onChanged: (value) => setState(() => _treatSharePercent = value),
          ),
          Text(
            '10% or less leaves at least 90% of calories for complete meals.',
            style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          Text('Calories per treat', style: textTheme.titleMedium),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final kcal in const <double>[2, 4, 6, 10])
                ChoiceChip(
                  label: Text('${kcal.toStringAsFixed(0)} kcal'),
                  selected: _kcalPerTreat == kcal,
                  onSelected: (selected) {
                    if (selected) setState(() => _kcalPerTreat = kcal);
                  },
                ),
            ],
          ),
          const SizedBox(height: 20),
          Text('Training sessions per day', style: textTheme.titleMedium),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final count in const <int>[1, 2, 3, 4])
                ChoiceChip(
                  label: Text(count == 1 ? '1 session' : '$count sessions'),
                  selected: _sessionsPerDay == count,
                  onSelected: (selected) {
                    if (selected) setState(() => _sessionsPerDay = count);
                  },
                ),
            ],
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: _reset,
            icon: const Icon(Icons.restart_alt),
            label: const Text('Reset defaults'),
          ),
        ],
      ),
    );
  }

  Widget _buildResultsColumn(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final budget = _budget;
    final sessionWord = _sessionsPerDay == 1 ? 'session' : 'sessions';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TrainTailCard(
          color: scheme.primaryContainer,
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'TREATS PER SESSION',
                style: textTheme.labelLarge?.copyWith(
                  color: scheme.onPrimaryContainer,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                formatTreatCount(budget.treatsPerSession),
                style: TextStyle(
                  color: scheme.onPrimaryContainer,
                  fontSize: 46,
                  fontWeight: FontWeight.w800,
                  height: 1.05,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '${formatTreatCount(budget.treatsPerDay)} treats a day split across $_sessionsPerDay $sessionWord',
                style: textTheme.bodyMedium?.copyWith(color: scheme.onPrimaryContainer),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ResponsiveGrid(
          maxColumns: 2,
          minItemWidth: 130,
          spacing: 12,
          children: [
            StatCard(
              icon: Icons.restaurant_outlined,
              value: budget.dailyTreatKcal.toStringAsFixed(0),
              label: 'treat kcal / day',
            ),
            StatCard(
              icon: Icons.calculate_outlined,
              value: formatTreatCount(budget.treatsPerDay),
              label: 'treats / day',
            ),
            StatCard(
              icon: Icons.check_circle_outline,
              value: budget.mainMealKcal.toStringAsFixed(0),
              label: 'meal kcal left',
            ),
            StatCard(
              icon: Icons.verified_outlined,
              value: '${_treatSharePercent.round()}%',
              label: 'treat share',
            ),
          ],
        ),
        const SizedBox(height: 16),
        TrainTailCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Planning estimate', style: textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(
                'Every dog\'s metabolism is different. Treats shown are rounded estimates — check treat packaging and consult your vet for weight-loss diets.',
                style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: widget.onOpenGuide,
                  icon: const Icon(Icons.menu_book_outlined),
                  label: const Text('Read the 10% rule guide'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
