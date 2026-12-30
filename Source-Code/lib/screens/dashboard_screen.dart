import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onSelectTab,
    required this.onOpenLogin,
  });

  final ValueChanged<int> onSelectTab;
  final VoidCallback onOpenLogin;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    return TrainTailPage(
      icon: Icons.pets,
      title: 'Train Tail',
      subtitle: 'Positive-reinforcement dog training',
      trailing: OutlinedButton.icon(
        onPressed: onOpenLogin,
        icon: const Icon(Icons.person_outline),
        label: const Text('Sign in'),
      ),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.heroStart, AppColors.heroEnd],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const TagPill(
                label: 'POSITIVE REINFORCEMENT',
                backgroundColor: AppColors.heroCream,
                textColor: AppColors.heroStart,
              ),
              const SizedBox(height: 18),
              const Text(
                'Build better habits, one session at a time',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  height: 1.25,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Short, upbeat sessions and smart treat budgets for your dog — all offline.',
                style: TextStyle(color: AppColors.heroCream, fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 22),
              ActionButtonBar(
                children: [
                  FilledButton.icon(
                    onPressed: () => onSelectTab(1),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.heroStart,
                    ),
                    icon: const Icon(Icons.calculate),
                    label: const Text('Plan training treats'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => onSelectTab(3),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Color(0x99FFFFFF)),
                    ),
                    icon: const Icon(Icons.menu_book_outlined),
                    label: const Text('Training guide'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        const SectionHeader(
          title: 'Training essentials',
          subtitle: 'Simple foundations for kind, consistent practice',
        ),
        const SizedBox(height: 16),
        ResponsiveGrid(
          maxColumns: 3,
          minItemWidth: 240,
          children: [
            const InfoCard(
              icon: Icons.school_outlined,
              tag: 'COMMANDS',
              title: 'Focus on Sit, Stay, Recall',
              body: 'Keep each cue to 3–5 minutes at a time and reward small, clear wins.',
            ),
            InfoCard(
              icon: Icons.restaurant_outlined,
              tag: 'NUTRITION',
              title: 'Smart treat budgets',
              body: 'Keep training treats within 10% of daily calories to support a healthy weight.',
              badgeColor: scheme.secondaryContainer,
              badgeIconColor: scheme.onSecondaryContainer,
            ),
            InfoCard(
              icon: Icons.timer_outlined,
              tag: 'ROUTINE',
              title: 'Short, regular sessions',
              body: 'Two or three calm practice moments a day beat one long, tiring session.',
              badgeColor: scheme.tertiaryContainer,
              badgeIconColor: scheme.onTertiaryContainer,
            ),
          ],
        ),
        const SizedBox(height: 24),
        TrainTailCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Tip of the day', style: textTheme.titleMedium),
              const SizedBox(height: 10),
              const BulletPoint(
                text: 'Reward within one second of the behavior you like so the connection is clear.',
              ),
              const SizedBox(height: 16),
              Text(
                'Ready to check today\'s reward budget? Open the calculator or revisit your history.',
                style: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: 18),
              ActionButtonBar(
                children: [
                  FilledButton.icon(
                    onPressed: () => onSelectTab(1),
                    icon: const Icon(Icons.calculate_outlined),
                    label: const Text('Open treat calculator'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => onSelectTab(2),
                    icon: const Icon(Icons.history_outlined),
                    label: const Text('View history'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
