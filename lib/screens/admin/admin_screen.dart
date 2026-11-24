import 'package:flutter/material.dart';

import '../../models/match_model.dart';
import '../../utils/sample_data.dart';
import '../../widgets/match_card.dart';
import '../../widgets/score_update_dialog.dart';
import 'match_form_screen.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  Future<void> _updateScore(MatchModel match) async {
    final updated = await showDialog<MatchModel>(
      context: context,
      builder: (_) => ScoreUpdateDialog(match: match),
    );

    if (updated == null || !mounted) return;

    final index = SampleData.matches.indexWhere((m) => m.id == updated.id);
    if (index == -1) return;

    setState(() {
      SampleData.matches[index] = updated;
    });
  }

  Future<void> _openForm({MatchModel? match}) async {
    final result = await Navigator.of(context).push<MatchModel>(
      MaterialPageRoute(builder: (_) => MatchFormScreen(match: match)),
    );

    if (result == null || !mounted) return;

    setState(() {
      final index = SampleData.matches.indexWhere((m) => m.id == result.id);
      if (index == -1) {
        SampleData.matches.add(result);
      } else {
        SampleData.matches[index] = result;
      }
    });
  }

  Future<void> _deleteMatch(MatchModel match) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete match?'),
        content: Text(
          '${match.teamAName} vs ${match.teamBName} will be removed.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() {
      SampleData.matches.removeWhere((m) => m.id == match.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final matches = [...SampleData.matches]
      ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        icon: const Icon(Icons.add),
        label: const Text('Add match'),
      ),
      body: matches.isEmpty
          ? const Center(
              child: Text('No matches yet. Tap "Add match" to create one.'),
            )
          : ListView(
              padding: const EdgeInsets.only(top: 8, bottom: 96),
              children: [
                for (final match in matches)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      MatchCard(match: match),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () => _updateScore(match),
                                icon: const Icon(Icons.edit_note),
                                label: const Text('Score'),
                              ),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              tooltip: 'Edit',
                              onPressed: () => _openForm(match: match),
                              icon: const Icon(Icons.edit_outlined),
                            ),
                            IconButton(
                              tooltip: 'Delete',
                              onPressed: () => _deleteMatch(match),
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
              ],
            ),
    );
  }
}