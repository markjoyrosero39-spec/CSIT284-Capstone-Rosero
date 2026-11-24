import 'package:flutter_test/flutter_test.dart';
import 'package:intrams_scoreboard_schedule/models/match_model.dart';
import 'package:intrams_scoreboard_schedule/services/standings_calculator.dart';
import 'package:intrams_scoreboard_schedule/utils/sample_data.dart';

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
  test('sample data produces the expected standings order', () {
    final rows = StandingsCalculator.calculate(
      teams: SampleData.teams,
      matches: SampleData.matches,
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

  test('live and upcoming matches are ignored', () {
    final liveOnly = SampleData.matches
        .where((m) => m.status == MatchStatus.live)
        .toList();

    final rows = StandingsCalculator.calculate(
      teams: SampleData.teams,
      matches: liveOnly,
    );

    for (final row in rows) {
      expect(row.played, 0);
      expect(row.standingPoints, 0);
    }
  });

  test('teams with equal points are ranked by point difference', () {
    final rows = StandingsCalculator.calculate(
      teams: SampleData.teams,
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