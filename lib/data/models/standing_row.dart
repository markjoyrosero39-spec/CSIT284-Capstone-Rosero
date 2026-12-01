class StandingRow {
  final String teamId;
  final String teamName;
  final int played;
  final int wins;
  final int losses;
  final int pointsFor;
  final int pointsAgainst;
  final int standingPoints;

  const StandingRow({
    required this.teamId,
    required this.teamName,
    required this.played,
    required this.wins,
    required this.losses,
    required this.pointsFor,
    required this.pointsAgainst,
    required this.standingPoints,
  });

  int get pointDifference => pointsFor - pointsAgainst;
  double get winRate => played == 0 ? 0 : wins / played;

  StandingRow copyWith({
    String? teamId,
    String? teamName,
    int? played,
    int? wins,
    int? losses,
    int? pointsFor,
    int? pointsAgainst,
    int? standingPoints,
  }) {
    return StandingRow(
      teamId: teamId ?? this.teamId,
      teamName: teamName ?? this.teamName,
      played: played ?? this.played,
      wins: wins ?? this.wins,
      losses: losses ?? this.losses,
      pointsFor: pointsFor ?? this.pointsFor,
      pointsAgainst: pointsAgainst ?? this.pointsAgainst,
      standingPoints: standingPoints ?? this.standingPoints,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StandingRow && runtimeType == other.runtimeType && teamId == other.teamId;

  @override
  int get hashCode => teamId.hashCode;
}
