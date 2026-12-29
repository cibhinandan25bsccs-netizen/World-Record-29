import 'package:material_ui/material_ui.dart';

import '../widgets/common_widgets.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key, required this.onPlanTreats});

  final VoidCallback onPlanTreats;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return TrainTailPage(
      icon: Icons.history,
      title: 'Training history',
      subtitle: 'Saved treat plans and session logs in one place',
      trailing: const TagPill(label: '0 SAVED PLANS'),
      children: [
        TrainTailCard(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const IconBadge(icon: Icons.history, size: 68),
              const SizedBox(height: 20),
              Text('No saved plans yet', style: textTheme.headlineSmall),
              const SizedBox(height: 10),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 460),
                child: Text(
                  'Offline saving arrives in milestone M3. For now, you can calculate and adjust treat budgets live on the Treats tab.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                ),
              ),
              const SizedBox(height: 24),
              ActionButtonBar(
                children: [
                  FilledButton.icon(
                    onPressed: onPlanTreats,
                    icon: const Icon(Icons.calculate),
                    label: const Text('Open treat calculator'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const SectionHeader(
          title: 'What you\'ll track here',
          subtitle: 'Planned for milestone M3 with on-device storage',
        ),
        const SizedBox(height: 16),
        ResponsiveGrid(
          maxColumns: 3,
          minItemWidth: 220,
          children: [
            const InfoCard(
              icon: Icons.restaurant_outlined,
              title: 'Saved treat plans',
              body: 'Budget presets with daily calories, treat size, and treats per session.',
            ),
            InfoCard(
              icon: Icons.school_outlined,
              title: 'Session logs',
              body: 'Practice notes for cues like Sit, Stay, and Recall with duration and rewards.',
              badgeColor: scheme.secondaryContainer,
              badgeIconColor: scheme.onSecondaryContainer,
            ),
            InfoCard(
              icon: Icons.verified_outlined,
              title: 'Private & offline',
              body: 'Stored on your device using shared_preferences. No account or network needed.',
              badgeColor: scheme.tertiaryContainer,
              badgeIconColor: scheme.onTertiaryContainer,
            ),
          ],
        ),
      ],
    );
  }
}
