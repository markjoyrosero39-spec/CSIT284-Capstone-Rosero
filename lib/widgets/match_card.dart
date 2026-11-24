import 'package:flutter/material.dart';

import '../models/match_model.dart';
import '../utils/date_formatter.dart';
import 'status_chip.dart';

class MatchCard extends StatelessWidget {
  final MatchModel match;

  const MatchCard({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final showScore = match.status != MatchStatus.upcoming;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${DateFormatter.formatDate(match.scheduledAt)} • '
                    '${DateFormatter.formatTime(match.scheduledAt)}',
                    style: theme.textTheme.labelLarge,
                  ),
                ),
                StatusChip(status: match.status),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    match.teamAName,
                    style: theme.textTheme.titleMedium,
                    textAlign: TextAlign.left,
                  ),
                ),
                if (showScore)
                  Text(
                    '${match.scoreA}',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    match.teamBName,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                if (showScore)
                  Text(
                    '${match.scoreB}',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              match.venue,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}