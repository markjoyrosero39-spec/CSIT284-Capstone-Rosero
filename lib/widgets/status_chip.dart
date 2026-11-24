import 'package:flutter/material.dart';

import '../models/match_model.dart';

class StatusChip extends StatelessWidget {
  final MatchStatus status;

  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final label = switch (status) {
      MatchStatus.upcoming => 'UPCOMING',
      MatchStatus.live => 'LIVE',
      MatchStatus.finished => 'FINISHED',
    };

    final color = switch (status) {
      MatchStatus.upcoming => Colors.grey.shade600,
      MatchStatus.live => Colors.red,
      MatchStatus.finished => Colors.green.shade700,
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}