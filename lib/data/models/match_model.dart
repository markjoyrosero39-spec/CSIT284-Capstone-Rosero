import 'dart:ui';

enum MatchStatus { upcoming, live, finished }

extension MatchStatusExtension on MatchStatus {
  String get label {
    switch (this) {
      case MatchStatus.upcoming:
        return 'Upcoming';
      case MatchStatus.live:
        return 'Live';
      case MatchStatus.finished:
        return 'Finished';
    }
  }

  Color get color {
    switch (this) {
      case MatchStatus.upcoming:
        return const Color(0xFF6B7280);
      case MatchStatus.live:
        return const Color(0xFFFF4D4D);
      case MatchStatus.finished:
        return const Color(0xFF10B981);
    }
  }

  Color get chipBackground {
    switch (this) {
      case MatchStatus.upcoming:
        return const Color(0xFFE5E7EB);
      case MatchStatus.live:
        return const Color(0xFFFEE2E2);
      case MatchStatus.finished:
        return const Color(0xFFD1FAE5);
    }
  }
}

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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'teamAId': teamAId,
      'teamBId': teamBId,
      'teamAName': teamAName,
      'teamBName': teamBName,
      'scheduledAt': scheduledAt.toIso8601String(),
      'venue': venue,
      'status': status.index,
      'scoreA': scoreA,
      'scoreB': scoreB,
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      id: json['id'] as String,
      teamAId: json['teamAId'] as String,
      teamBId: json['teamBId'] as String,
      teamAName: json['teamAName'] as String,
      teamBName: json['teamBName'] as String,
      scheduledAt: DateTime.parse(json['scheduledAt'] as String),
      venue: json['venue'] as String,
      status: MatchStatus.values[json['status'] as int],
      scoreA: json['scoreA'] as int,
      scoreB: json['scoreB'] as int,
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : null,
    );
  }

  bool get isFinished => status == MatchStatus.finished;
  bool get isLive => status == MatchStatus.live;
  bool get isUpcoming => status == MatchStatus.upcoming;

  String get scoreDisplay {
    if (isUpcoming) return '-';
    return '$scoreA - $scoreB';
  }

  String get winnerId {
    if (!isFinished) return '';
    if (scoreA > scoreB) return teamAId;
    if (scoreB > scoreA) return teamBId;
    return '';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MatchModel && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() =>
      'MatchModel(id: $id, $teamAName $scoreA - $scoreB $teamBName)';
}
