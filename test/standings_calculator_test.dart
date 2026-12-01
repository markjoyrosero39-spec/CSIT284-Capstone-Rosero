import 'package:flutter_test/flutter_test.dart';
import 'package:intrams_scoreboard_schedule/data/models/match_model.dart';
import 'package:intrams_scoreboard_schedule/data/models/team.dart';
import 'package:intrams_scoreboard_schedule/data/repositories/match_repository.dart';

List<Team> teams = [
  const Team(id: 'dragons', name: 'Dragons', shortName: 'DRG'),
  const Team(id: 'sharks', name: 'Sharks', shortName: 'SHK'),
  const Team(id: 'eagles', name: 'Eagles', shortName: 'EGL'),
  const Team(id: 'tigers', name: 'Tigers', shortName: 'TGR'),
];

MatchModel finishedMatch({
  required String id,
  required String teamAId,
  required String teamBId,
  required int scoreA,
  required int scoreB,
}) {
  return MatchModel(
    id: id,
    teamAId: teamAId,
    teamBId: teamBId,
    teamAName: teamAId,
    teamBName: teamBId,
    scheduledAt: DateTime(2026, 11, 20, 9),
    venue: 'Court 1',
    status: MatchStatus.finished,
    scoreA: scoreA,
    scoreB: scoreB,
  );
}

void main() {
  test('calculates expected standings order', () {
    final rows = StandingsCalculator.calculate(
      teams: teams,
      matches: [
        finishedMatch(id: 'm4', teamAId: 'sharks', teamBId: 'tigers', scoreA: 61, scoreB: 55),
        finishedMatch(id: 'm5', teamAId: 'dragons', teamBId: 'tigers', scoreA: 60, scoreB: 48),
        finishedMatch(id: 'm6', teamAId: 'eagles', teamBId: 'sharks', scoreA: 50, scoreB: 57),
      ],
    );

    expect(rows.map((r) => r.teamId).toList(),
        ['sharks', 'dragons', 'eagles', 'tigers']);

    final sharks = rows.first;
    expect(sharks.wins, 2);
    expect(sharks.losses, 0);
    expect(sharks.pointsFor, 118);
    expect(sharks.pointsAgainst, 105);
    expect(sharks.pointDifference, 13);
    expect(sharks.standingPoints, 4);
  });

  test('ignores live and upcoming matches', () {
    final liveOnly = [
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
      ),
    ];

    final rows = StandingsCalculator.calculate(
      teams: teams,
      matches: liveOnly,
    );

    for (final row in rows) {
      expect(row.played, 0);
      expect(row.standingPoints, 0);
    }
  });

  test('ranks equal points by point difference', () {
    final rows = StandingsCalculator.calculate(
      teams: teams,
      matches: [
        finishedMatch(id: 'a', teamAId: 'dragons', teamBId: 'tigers', scoreA: 60, scoreB: 48),
        finishedMatch(id: 'b', teamAId: 'sharks', teamBId: 'eagles', scoreA: 50, scoreB: 40),
      ],
    );

    expect(rows[0].teamId, 'dragons');
    expect(rows[1].teamId, 'sharks');
    expect(rows[0].standingPoints, rows[1].standingPoints);
  });
}
