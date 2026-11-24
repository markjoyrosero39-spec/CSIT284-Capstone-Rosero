import 'package:flutter/material.dart';

import '../models/standing_row.dart';
import '../services/standings_calculator.dart';
import '../utils/sample_data.dart';

class StandingsScreen extends StatelessWidget {
  const StandingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = StandingsCalculator.calculate(
      teams: SampleData.teams,
      matches: SampleData.matches,
    );

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.all(16),
      child: DataTable(
        columnSpacing: 20,
        columns: const [
          DataColumn(label: Text('#')),
          DataColumn(label: Text('Team')),
          DataColumn(label: Text('W'), numeric: true),
          DataColumn(label: Text('L'), numeric: true),
          DataColumn(label: Text('PF'), numeric: true),
          DataColumn(label: Text('PA'), numeric: true),
          DataColumn(label: Text('Diff'), numeric: true),
          DataColumn(label: Text('Pts'), numeric: true),
        ],
        rows: [
          for (var i = 0; i < rows.length; i++) _buildRow(i + 1, rows[i]),
        ],
      ),
    );
  }

  DataRow _buildRow(int position, StandingRow row) {
    final diff = row.pointDifference;
    final diffText = diff > 0 ? '+$diff' : '$diff';

    return DataRow(
      cells: [
        DataCell(Text('$position')),
        DataCell(Text(row.teamName)),
        DataCell(Text('${row.wins}')),
        DataCell(Text('${row.losses}')),
        DataCell(Text('${row.pointsFor}')),
        DataCell(Text('${row.pointsAgainst}')),
        DataCell(Text(diffText)),
        DataCell(Text('${row.standingPoints}')),
      ],
    );
  }
}