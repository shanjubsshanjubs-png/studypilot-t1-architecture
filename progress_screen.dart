import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../core/widgets/app_card.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/stat_tile.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  // Focus hours for Mon..Sun (sample data).
  static const List<double> _hours = [2, 3.5, 1, 4, 2.5, 0.5, 3];
  static const List<String> _days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const maxBarHeight = 120.0;

    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          const Row(
            children: [
              Expanded(
                child: StatTile(
                  icon: Icons.task_alt,
                  value: '12',
                  label: 'Completed',
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: StatTile(
                  icon: Icons.pending_actions,
                  value: '4',
                  label: 'Pending',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Focus hours this week'),
          const SizedBox(height: AppSpacing.sm),
          AppCard(
            child: SizedBox(
              height: maxBarHeight + 28,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var i = 0; i < _hours.length; i++)
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            height: (_hours[i] / 4) * maxBarHeight,
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(_days[i], style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
