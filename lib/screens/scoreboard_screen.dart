import 'package:flutter/material.dart';

import '../models/match_model.dart';
import '../utils/date_formatter.dart';
import '../utils/sample_data.dart';
import '../widgets/match_card.dart';
import '../widgets/status_chip.dart';

class ScoreboardScreen extends StatelessWidget {
  const ScoreboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final live = SampleData.matches
        .where((m) => m.status == MatchStatus.live)
        .toList();

    final finished = SampleData.matches
        .where((m) => m.status == MatchStatus.finished)
        .toList()
      ..sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));

    if (live.isNotEmpty) {
      return ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final match in live) _LiveScoreCard(match: match),
        ],
      );
    }

    return ListView(
      padding: const EdgeInsets.only(bottom: 16),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(
            'No live game right now.',
            style: theme.textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
        ),
        if (finished.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text(
              'Last result',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          MatchCard(match: finished.first),
        ],
      ],
    );
  }
}

class _LiveScoreCard extends StatelessWidget {
  final MatchModel match;

  const _LiveScoreCard({required this.match});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final updated = match.updatedAt;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const StatusChip(status: MatchStatus.live),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    match.teamAName,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '${match.scoreA}',
                  style: theme.textTheme.displayMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    '-',
                    style: theme.textTheme.headlineMedium,
                  ),
                ),
                Text(
                  '${match.scoreB}',
                  style: theme.textTheme.displayMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Expanded(
                  child: Text(
                    match.teamBName,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              match.venue,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 4),
            Text(
              updated == null
                  ? 'Not updated yet'
                  : 'Updated ${DateFormatter.formatTime(updated)}',
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}