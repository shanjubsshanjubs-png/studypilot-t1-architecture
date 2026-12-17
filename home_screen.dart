import 'package:flutter/material.dart';

import '../../app/routes.dart';
import '../../app/theme.dart';
import '../../core/data/sample_data.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/stat_tile.dart';
import '../../core/widgets/task_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenAssistant});

  final VoidCallback onOpenAssistant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final todayTasks = sampleTasks.take(3).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('StudyPilot')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Text(
            'Welcome back',
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text("Here's your day at a glance.", style: theme.textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.md),
          const Row(
            children: [
              Expanded(
                child: StatTile(
                  icon: Icons.today,
                  value: '3',
                  label: 'Due today',
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: StatTile(
                  icon: Icons.local_fire_department,
                  value: '5',
                  label: 'Day streak',
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: StatTile(
                  icon: Icons.timer,
                  value: '2.5h',
                  label: 'Focus time',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          SectionHeader(
            title: "Today's tasks",
            actionLabel: 'See all',
            onAction: () {},
          ),
          const SizedBox(height: AppSpacing.sm),
          for (final task in todayTasks) ...[
            TaskTile(
              task: task,
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.taskDetail,
                arguments: task,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          const SizedBox(height: AppSpacing.md),
          AppCard(
            onTap: onOpenAssistant,
            child: Row(
              children: [
                Icon(Icons.auto_awesome, color: theme.colorScheme.primary),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text('Need help planning? Ask the AI assistant.'),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
