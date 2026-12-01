import 'package:flutter/material.dart';

import '../../core/constants/app_dimensions.dart';
import '../../data/models/match_model.dart';
import '../../widgets/match_card.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {},
      child: ListView(
        padding: const EdgeInsets.all(AppDimensions.md),
        children: [
          SectionHeader(title: 'Live', count: 1),
          const SizedBox(height: AppDimensions.sm),
          EmptyState(
            icon: Icons.sports_score,
            title: 'No live games right now',
            subtitle: 'Live matches will appear here when a game is in progress.',
          ),
          const SizedBox(height: AppDimensions.lg),
          SectionHeader(title: 'Upcoming', count: 2),
          const SizedBox(height: AppDimensions.sm),
          ..._upcomingMatches.map((m) => MatchCard(match: m)),
          const SizedBox(height: AppDimensions.lg),
          SectionHeader(title: 'Finished', count: 3),
          const SizedBox(height: AppDimensions.sm),
          ..._finishedMatches.map((m) => MatchCard(match: m)),
        ],
      ),
    );
  }

  List<MatchModel> get _upcomingMatches => [
    MatchModel(
      id: 'm2',
      teamAId: 'eagles',
      teamBId: 'tigers',
      teamAName: 'Eagles',
      teamBName: 'Tigers',
      scheduledAt: DateTime(2026, 11, 27, 9, 0),
      venue: 'Court 1',
    ),
    MatchModel(
      id: 'm3',
      teamAId: 'dragons',
      teamBId: 'eagles',
      teamAName: 'Dragons',
      teamBName: 'Eagles',
      scheduledAt: DateTime(2026, 11, 27, 10, 0),
      venue: 'Court 2',
    ),
  ];

  List<MatchModel> get _finishedMatches => [
    MatchModel(
      id: 'm4',
      teamAId: 'sharks',
      teamBId: 'tigers',
      teamAName: 'Sharks',
      teamBName: 'Tigers',
      scheduledAt: DateTime(2026, 11, 23, 15, 0),
      venue: 'Court 1',
      status: MatchStatus.finished,
      scoreA: 61,
      scoreB: 55,
      updatedAt: DateTime(2026, 11, 23, 16, 5),
    ),
    MatchModel(
      id: 'm5',
      teamAId: 'dragons',
      teamBId: 'tigers',
      teamAName: 'Dragons',
      teamBName: 'Tigers',
      scheduledAt: DateTime(2026, 11, 22, 15, 0),
      venue: 'Court 2',
      status: MatchStatus.finished,
      scoreA: 60,
      scoreB: 48,
      updatedAt: DateTime(2026, 11, 22, 16, 10),
    ),
    MatchModel(
      id: 'm6',
      teamAId: 'eagles',
      teamBId: 'sharks',
      teamAName: 'Eagles',
      teamBName: 'Sharks',
      scheduledAt: DateTime(2026, 11, 21, 15, 0),
      venue: 'Court 1',
      status: MatchStatus.finished,
      scoreA: 50,
      scoreB: 57,
      updatedAt: DateTime(2026, 11, 21, 16, 15),
    ),
  ];
}

