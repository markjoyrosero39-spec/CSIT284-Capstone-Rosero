import 'package:flutter/material.dart';

import '../models/match_model.dart';
import '../utils/sample_data.dart';
import '../widgets/match_card.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final matches = SampleData.matches;

    final live = matches.where((m) => m.status == MatchStatus.live).toList();
    final upcoming = matches
        .where((m) => m.status == MatchStatus.upcoming)
        .toList()
      ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
    final finished = matches
        .where((m) => m.status == MatchStatus.finished)
        .toList()
      ..sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));

    return ListView(
      padding: const EdgeInsets.only(bottom: 16),
      children: [
        _SectionHeader(title: 'Live', count: live.length),
        for (final match in live) MatchCard(match: match),
        _SectionHeader(title: 'Upcoming', count: upcoming.length),
        for (final match in upcoming) MatchCard(match: match),
        _SectionHeader(title: 'Finished', count: finished.length),
        for (final match in finished) MatchCard(match: match),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final int count;

  const _SectionHeader({required this.title, required this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Text(
        '$title ($count)',
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}