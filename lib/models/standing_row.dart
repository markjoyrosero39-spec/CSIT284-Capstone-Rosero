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
}