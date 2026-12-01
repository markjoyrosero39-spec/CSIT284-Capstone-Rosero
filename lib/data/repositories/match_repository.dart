import 'package:flutter/foundation.dart';

import '../../data/models/match_model.dart';
import '../../data/models/standing_row.dart';
import '../../data/models/team.dart';
import '../../core/config/app_config.dart';

class MatchRepository extends ChangeNotifier {
  final List<Team> _teams = [
    const Team(id: 'dragons', name: 'Dragons', shortName: 'DRG', color: '0xFF0F6B5E'),
    const Team(id: 'sharks', name: 'Sharks', shortName: 'SHK', color: '0xFFEF4444'),
    const Team(id: 'eagles', name: 'Eagles', shortName: 'EGL', color: '0xFFF59E0B'),
    const Team(id: 'tigers', name: 'Tigers', shortName: 'TGR', color: '0xFF8B5CF6'),
  ];

  final List<MatchModel> _matches = [
    MatchModel(
      id: 'm1',
      teamAId: 'dragons',
      teamBId: 'sharks',
      teamAName: 'Dragons',
      teamBName: 'Sharks',
      scheduledAt: DateTime(2026, 11, 24, 9, 0),
      venue: 'Court 1',
      status: MatchStatus.live,
      scoreA: 58,
      scoreB: 52,
      updatedAt: DateTime(2026, 11, 24, 9, 42),
    ),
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

  List<Team> get teams => List.unmodifiable(_teams);
  List<MatchModel> get matches => List.unmodifiable(_matches);

  Team? findTeam(String id) => _teams.firstWhere((t) => t.id == id, orElse: () => throw StateError('Team not found: $id'));

  MatchModel? findMatch(String id) => _matches.firstWhere((m) => m.id == id, orElse: () => throw StateError('Match not found: $id'));

  List<MatchModel> get liveMatches => _matches.where((m) => m.isLive).toList()
    ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

  List<MatchModel> get upcomingMatches => _matches.where((m) => m.isUpcoming).toList()
    ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

  List<MatchModel> get finishedMatches => _matches.where((m) => m.isFinished).toList()
    ..sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));

  List<StandingRow> get standings => StandingsCalculator.calculate(
    teams: _teams,
    matches: _matches,
  );

  void addMatch(MatchModel match) {
    _matches.add(match);
    notifyListeners();
  }

  void updateMatch(MatchModel match) {
    final index = _matches.indexWhere((m) => m.id == match.id);
    if (index == -1) return;
    _matches[index] = match;
    notifyListeners();
  }

  void deleteMatch(String id) {
    _matches.removeWhere((m) => m.id == id);
    notifyListeners();
  }

  void addTeam(Team team) {
    _teams.add(team);
    notifyListeners();
  }

  void updateTeam(Team team) {
    final index = _teams.indexWhere((t) => t.id == team.id);
    if (index == -1) return;
    _teams[index] = team;
    notifyListeners();
  }

  void deleteTeam(String id) {
    _teams.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  void reset() {
    _matches.clear();
    _teams.clear();
    notifyListeners();
  }
}

class StandingsCalculator {
  static List<StandingRow> calculate({
    required List<Team> teams,
    required List<MatchModel> matches,
  }) {
    final tallies = {
      for (final team in teams)
        team.id: _Tally(teamId: team.id, teamName: team.name),
    };

    for (final match in matches) {
      if (match.status != MatchStatus.finished) continue;

      final teamA = tallies[match.teamAId];
      final teamB = tallies[match.teamBId];
      if (teamA == null || teamB == null) continue;

      teamA.played++;
      teamB.played++;
      teamA.pointsFor += match.scoreA;
      teamA.pointsAgainst += match.scoreB;
      teamB.pointsFor += match.scoreB;
      teamB.pointsAgainst += match.scoreA;

      if (match.scoreA > match.scoreB) {
        teamA.wins++;
        teamB.losses++;
      } else if (match.scoreB > match.scoreA) {
        teamB.wins++;
        teamA.losses++;
      }
    }

    final rows = tallies.values.map((tally) => tally.toRow()).toList()
      ..sort((a, b) {
        final byPoints = b.standingPoints.compareTo(a.standingPoints);
        if (byPoints != 0) return byPoints;
        final byDifference = b.pointDifference.compareTo(a.pointDifference);
        if (byDifference != 0) return byDifference;
        return b.pointsFor.compareTo(a.pointsFor);
      });

    return rows;
  }
}

class _Tally {
  final String teamId;
  final String teamName;
  int played = 0;
  int wins = 0;
  int losses = 0;
  int pointsFor = 0;
  int pointsAgainst = 0;

  _Tally({required this.teamId, required this.teamName});

  StandingRow toRow() {
    return StandingRow(
      teamId: teamId,
      teamName: teamName,
      played: played,
      wins: wins,
      losses: losses,
      pointsFor: pointsFor,
      pointsAgainst: pointsAgainst,
      standingPoints:
          wins * AppConfig.pointsForWin + losses * AppConfig.pointsForLoss,
    );
  }
}
