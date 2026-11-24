enum MatchStatus { upcoming, live, finished }

class MatchModel {
  final String id;
  final String teamAId;
  final String teamBId;
  final String teamAName;
  final String teamBName;
  final DateTime scheduledAt;
  final String venue;
  final MatchStatus status;
  final int scoreA;
  final int scoreB;
  final DateTime? updatedAt;

  const MatchModel({
    required this.id,
    required this.teamAId,
    required this.teamBId,
    required this.teamAName,
    required this.teamBName,
    required this.scheduledAt,
    required this.venue,
    this.status = MatchStatus.upcoming,
    this.scoreA = 0,
    this.scoreB = 0,
    this.updatedAt,
  });

  MatchModel copyWith({
    String? teamAId,
    String? teamBId,
    String? teamAName,
    String? teamBName,
    DateTime? scheduledAt,
    String? venue,
    MatchStatus? status,
    int? scoreA,
    int? scoreB,
    DateTime? updatedAt,
  }) {
    return MatchModel(
      id: id,
      teamAId: teamAId ?? this.teamAId,
      teamBId: teamBId ?? this.teamBId,
      teamAName: teamAName ?? this.teamAName,
      teamBName: teamBName ?? this.teamBName,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      venue: venue ?? this.venue,
      status: status ?? this.status,
      scoreA: scoreA ?? this.scoreA,
      scoreB: scoreB ?? this.scoreB,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}