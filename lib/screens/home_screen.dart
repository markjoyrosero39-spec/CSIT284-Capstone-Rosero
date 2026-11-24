import 'package:flutter/material.dart';

import '../config/app_config.dart';
import '../models/match_model.dart';
import '../utils/sample_data.dart';
import '../widgets/match_card.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onNavigate;

  const HomeScreen({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final live = SampleData.matches
        .where((m) => m.status == MatchStatus.live)
        .toList();

    final upcoming = SampleData.matches
        .where((m) => m.status == MatchStatus.upcoming)
        .toList()
      ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

    final nextMatches = upcoming.take(3).toList();

    return ListView(
      padding: const EdgeInsets.only(bottom: 16),
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
          color: theme.colorScheme.primaryContainer,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppConfig.appName,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Basketball Intramurals',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Row(
            children: [
              Expanded(
                child: FilledButton.tonal(
                  onPressed: () => onNavigate(1),
                  child: const Text('Schedule'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton.tonal(
                  onPressed: () => onNavigate(2),
                  child: const Text('Scores'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton.tonal(
                  onPressed: () => onNavigate(3),
                  child: const Text('Standings'),
                ),
              ),
            ],
          ),
        ),
        const _SectionTitle(title: 'Live now'),
        if (live.isEmpty)
          const _EmptyMessage(text: 'No live games right now.')
        else
          for (final match in live) MatchCard(match: match),
        const _SectionTitle(title: 'Up next'),
        if (nextMatches.isEmpty)
          const _EmptyMessage(text: 'No upcoming matches.')
        else
          for (final match in nextMatches) MatchCard(match: match),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}

class _EmptyMessage extends StatelessWidget {
  final String text;

  const _EmptyMessage({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}