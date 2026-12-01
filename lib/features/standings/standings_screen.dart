import 'package:flutter/material.dart';

import '../../core/constants/app_dimensions.dart';
import '../../data/models/standing_row.dart';
import '../../widgets/match_card.dart';

class StandingsScreen extends StatelessWidget {
  const StandingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = _rows;

    return RefreshIndicator(
      onRefresh: () async {},
      child: ListView(
        padding: const EdgeInsets.all(AppDimensions.md),
        children: [
          SectionHeader(title: 'Standings', count: rows.length),
          const SizedBox(height: AppDimensions.sm),
          if (rows.isEmpty)
            EmptyState(
              icon: Icons.leaderboard_outlined,
              title: 'No standings yet',
              subtitle: 'Standings are calculated from finished matches.',
            )
          else
            _StandingsTable(rows: rows),
        ],
      ),
    );
  }

  List<StandingRow> get _rows => const [
    StandingRow(
      teamId: 'sharks',
      teamName: 'Sharks',
      played: 2,
      wins: 2,
      losses: 0,
      pointsFor: 118,
      pointsAgainst: 105,
      standingPoints: 4,
    ),
    StandingRow(
      teamId: 'dragons',
      teamName: 'Dragons',
      played: 2,
      wins: 1,
      losses: 1,
      pointsFor: 118,
      pointsAgainst: 103,
      standingPoints: 2,
    ),
    StandingRow(
      teamId: 'eagles',
      teamName: 'Eagles',
      played: 1,
      wins: 0,
      losses: 1,
      pointsFor: 50,
      pointsAgainst: 57,
      standingPoints: 0,
    ),
    StandingRow(
      teamId: 'tigers',
      teamName: 'Tigers',
      played: 2,
      wins: 0,
      losses: 2,
      pointsFor: 103,
      pointsAgainst: 118,
      standingPoints: 0,
    ),
  ];
}

class _StandingsTable extends StatelessWidget {
  final List<StandingRow> rows;

  const _StandingsTable({required this.rows});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: 24,
        headingRowHeight: 48,
        dataRowHeight: 56,
        columns: const [
          DataColumn(label: Text('#')),
          DataColumn(label: Text('Team')),
          DataColumn(label: Text('W'), numeric: true),
          DataColumn(label: Text('L'), numeric: true),
          DataColumn(label: Text('PF'), numeric: true),
          DataColumn(label: Text('PA'), numeric: true),
          DataColumn(label: Text('Diff'), numeric: true),
          DataColumn(label: Text('Pts'), numeric: true),
        ],
        rows: [
          for (var i = 0; i < rows.length; i++) _StandingsRow(i + 1, rows[i]),
        ],
      ),
    );
  }
}

class _StandingsRow extends DataRow {
  _StandingsRow(int position, StandingRow row)
      : super(
          cells: [
            DataCell(
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _positionColor(position).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$position',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            DataCell(
              Row(
                children: [
                  _TeamBadge(teamName: row.teamName),
                  const SizedBox(width: 12),
                  Text(
                    row.teamName,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            DataCell(Text('${row.wins}', style: const TextStyle(fontSize: 14))),
            DataCell(Text('${row.losses}', style: const TextStyle(fontSize: 14))),
            DataCell(Text('${row.pointsFor}', style: const TextStyle(fontSize: 14))),
            DataCell(Text('${row.pointsAgainst}', style: const TextStyle(fontSize: 14))),
            DataCell(
              Text(
                '${row.pointDifference > 0 ? '+' : ''}${row.pointDifference}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: row.pointDifference >= 0
                      ? const Color(0xFF10B981)
                      : const Color(0xFFEF4444),
                ),
              ),
            ),
            DataCell(
              Text(
                '${row.standingPoints}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        );

  static Color _positionColor(int position) {
    switch (position) {
      case 1:
        return const Color(0xFFF59E0B);
      case 2:
        return const Color(0xFF6B7280);
      case 3:
        return const Color(0xFFEF4444);
      default:
        return const Color(0xFF6B7280);
    }
  }
}

class _TeamBadge extends StatelessWidget {
  final String teamName;

  const _TeamBadge({required this.teamName});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF0F6B5E).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        _shortName(teamName),
        style: const TextStyle(
          color: Color(0xFF0F6B5E),
          fontWeight: FontWeight.w800,
          fontSize: 11,
        ),
      ),
    );
  }

  String _shortName(String name) {
    switch (name) {
      case 'Dragons': return 'DRG';
      case 'Sharks': return 'SHK';
      case 'Eagles': return 'EGL';
      case 'Tigers': return 'TGR';
      default: return name.substring(0, 3).toUpperCase();
    }
  }
}
