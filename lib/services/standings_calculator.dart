import '../config/app_config.dart';
import '../models/match_model.dart';
import '../models/standing_row.dart';
import '../models/team.dart';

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