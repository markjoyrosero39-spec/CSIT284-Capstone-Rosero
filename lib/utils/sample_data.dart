import '../models/match_model.dart';
import '../models/team.dart';

class SampleData {
  static final List<Team> teams = [
    const Team(id: 'dragons', name: 'Dragons', shortName: 'DRG'),
    const Team(id: 'sharks', name: 'Sharks', shortName: 'SHK'),
    const Team(id: 'eagles', name: 'Eagles', shortName: 'EGL'),
    const Team(id: 'tigers', name: 'Tigers', shortName: 'TGR'),
  ];

  static final List<MatchModel> matches = [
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
}