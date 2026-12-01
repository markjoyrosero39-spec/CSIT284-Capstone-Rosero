import 'package:flutter/material.dart';

import '../../core/constants/app_dimensions.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/match_model.dart';
import '../../widgets/match_card.dart';

class ScoreboardScreen extends StatelessWidget {
  const ScoreboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {},
      child: ListView(
        padding: const EdgeInsets.all(AppDimensions.md),
        children: [
          const _LiveScoreSection(),
          const SizedBox(height: AppDimensions.lg),
          const _LastResultSection(),
        ],
      ),
    );
  }
}

class _LiveScoreSection extends StatelessWidget {
  const _LiveScoreSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: 'Live Now', count: 1),
        const SizedBox(height: AppDimensions.sm),
        Card(
          elevation: 0,
          clipBehavior: Clip.antiAlias,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFF4D4D), Color(0xFFDC2626)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.sports_score, size: 14, color: Colors.white),
                            SizedBox(width: 6),
                            Text(
                              'LIVE',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Nov 24 • 9:00 AM',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.lg),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Dragons',
                              style: AppTextStyles.titleMedium.copyWith(
                                color: Colors.white.withValues(alpha: 0.85),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: AppDimensions.xs),
                            Text(
                              '58',
                              style: AppTextStyles.displayLarge.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppDimensions.lg),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'Sharks',
                              style: AppTextStyles.titleMedium.copyWith(
                                color: Colors.white.withValues(alpha: 0.85),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: AppDimensions.xs),
                            Text(
                              '52',
                              style: AppTextStyles.displayLarge.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.md),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 16, color: Colors.white.withValues(alpha: 0.9)),
                      const SizedBox(width: 6),
                      Text(
                        'Court 1',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LastResultSection extends StatelessWidget {
  const _LastResultSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: 'Last Result', count: 3),
        const SizedBox(height: AppDimensions.sm),
        MatchCard(
          match: MatchModel(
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
        ),
        const SizedBox(height: AppDimensions.sm),
        MatchCard(
          match: MatchModel(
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
        ),
      ],
    );
  }
}


