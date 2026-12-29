import 'package:material_ui/material_ui.dart';

import '../utils/treat_calculator.dart';
import '../widgets/common_widgets.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key, required this.onOpenCalculator});

  final VoidCallback onOpenCalculator;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return TrainTailPage(
      icon: Icons.menu_book,
      title: 'Training guide',
      subtitle: 'Kind, effective positive-reinforcement basics',
      trailing: const TagPill(label: 'BASICS'),
      children: [
        const SectionHeader(
          title: 'Four principles for happy training',
          subtitle: 'Build trust first — dogs learn fastest when training feels like a game',
        ),
        const SizedBox(height: 16),
        ResponsiveGrid(
          maxColumns: 2,
          minItemWidth: 250,
          children: [
            const InfoCard(
              icon: Icons.favorite_outline,
              title: 'Reward the good stuff',
              body: 'Mark and reward the behavior you want within one second so your dog connects action and reward.',
            ),
            InfoCard(
              icon: Icons.timer_outlined,
              title: 'Keep sessions tiny',
              body: 'Aim for 3–5 minutes per cue, two or three times a day. Always end on an easy win.',
              badgeColor: scheme.secondaryContainer,
              badgeIconColor: scheme.onSecondaryContainer,
            ),
            InfoCard(
              icon: Icons.restaurant_outlined,
              title: 'Use tiny, tasty treats',
              body: 'Pea-sized soft rewards keep motivation high without filling your dog up.',
              badgeColor: scheme.tertiaryContainer,
              badgeIconColor: scheme.onTertiaryContainer,
            ),
            const InfoCard(
              icon: Icons.psychology_outlined,
              title: 'Never punish confusion',
              body: 'If your dog struggles, lower the difficulty or shorten the distance and reward small steps.',
            ),
          ],
        ),
        const SizedBox(height: 28),
        const SectionHeader(
          title: 'The 10% treat rule',
          subtitle: 'A practical guideline to keep rewards and nutrition balanced',
        ),
        const SizedBox(height: 16),
        const TrainTailCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BulletPoint(text: 'Keep all treats and chews combined at or below 10% of daily calories.'),
              SizedBox(height: 12),
              BulletPoint(text: 'Reserve the other 90% of calories for complete, balanced meals.'),
              SizedBox(height: 12),
              BulletPoint(text: 'Break larger treats into pea-sized pieces — dogs value reward frequency, not treat size.'),
              SizedBox(height: 12),
              BulletPoint(text: 'Count treats given by family members so the daily budget is not doubled.'),
            ],
          ),
        ),
        const SizedBox(height: 20),
        ResponsiveGrid(
          maxColumns: 3,
          minItemWidth: 230,
          children: [
            _referenceCard(context, label: 'Small dog', dailyCaloriesKcal: 400, sessionsPerDay: 2),
            _referenceCard(context, label: 'Medium dog', dailyCaloriesKcal: 800, sessionsPerDay: 2),
            _referenceCard(context, label: 'Large dog', dailyCaloriesKcal: 1200, sessionsPerDay: 2),
          ],
        ),
        const SizedBox(height: 24),
        TrainTailCard(
          color: scheme.primaryContainer,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Ready to size treats for your dog?',
                style: textTheme.titleLarge?.copyWith(color: scheme.onPrimaryContainer),
              ),
              const SizedBox(height: 6),
              Text(
                'Open the calculator to adjust calories, treat size, and sessions per day.',
                style: textTheme.bodyMedium?.copyWith(color: scheme.onPrimaryContainer),
              ),
              const SizedBox(height: 18),
              ActionButtonBar(
                children: [
                  FilledButton.icon(
                    onPressed: onOpenCalculator,
                    icon: const Icon(Icons.calculate),
                    label: const Text('Try the treat calculator'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'General guidance only — every dog is different. For weight-loss or medical diets, follow your veterinarian\'s advice.',
          textAlign: TextAlign.center,
          style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _referenceCard(
    BuildContext context, {
    required String label,
    required double dailyCaloriesKcal,
    required int sessionsPerDay,
  }) {
    final budget = TreatBudget(
      dailyCaloriesKcal: dailyCaloriesKcal,
      treatSharePercent: 10,
      kcalPerTreat: 4,
      sessionsPerDay: sessionsPerDay,
    );
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return TrainTailCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TagPill(label: '${dailyCaloriesKcal.toStringAsFixed(0)} KCAL / DAY'),
          const SizedBox(height: 14),
          Text(label, style: textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            '${formatTreatCount(budget.treatsPerDay)} treats / day',
            style: textTheme.headlineSmall?.copyWith(color: scheme.primary),
          ),
          const SizedBox(height: 6),
          Text(
            '${budget.dailyTreatKcal.toStringAsFixed(0)} kcal of treats (4 kcal each) · ${formatTreatCount(budget.treatsPerSession)} per session',
            style: textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
