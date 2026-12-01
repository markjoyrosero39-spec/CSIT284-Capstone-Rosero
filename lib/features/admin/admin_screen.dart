import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../data/models/match_model.dart';
import '../../widgets/match_card.dart';
import 'match_form_screen.dart';
import 'widgets/score_update_dialog.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final List<MatchModel> _matches = [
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

  String _query = '';

  List<MatchModel> get _filtered {
    final q = _query.toLowerCase();
    return _matches
        .where((m) =>
            m.teamAName.toLowerCase().contains(q) ||
            m.teamBName.toLowerCase().contains(q) ||
            m.venue.toLowerCase().contains(q))
        .toList()
      ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));
  }

  Future<void> _updateScore(MatchModel match) async {
    final updated = await showDialog<MatchModel>(
      context: context,
      builder: (_) => ScoreUpdateDialog(match: match),
    );

    if (updated == null || !mounted) return;

    setState(() {
      final index = _matches.indexWhere((m) => m.id == updated.id);
      if (index != -1) _matches[index] = updated;
    });
  }

  Future<void> _openForm({MatchModel? match}) async {
    final result = await Navigator.of(context).push<MatchModel>(
      MaterialPageRoute(builder: (_) => MatchFormScreen(match: match)),
    );

    if (result == null || !mounted) return;

    setState(() {
      final index = _matches.indexWhere((m) => m.id == result.id);
      if (index == -1) {
        _matches.add(result);
      } else {
        _matches[index] = result;
      }
    });
  }

  Future<void> _deleteMatch(MatchModel match) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        ),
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
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() {
      _matches.removeWhere((m) => m.id == match.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Panel'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        icon: const Icon(Icons.add),
        label: const Text('Add match'),
      ),
      body: _filtered.isEmpty
          ? EmptyState(
              icon: Icons.tips_and_updates_outlined,
              title: 'No matches yet',
              subtitle: 'Tap "Add match" to create your first game.',
              action: FilledButton.icon(
                onPressed: () => _openForm(),
                icon: const Icon(Icons.add),
                label: const Text('Add Match'),
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppDimensions.md,
                    AppDimensions.md,
                    AppDimensions.md,
                    AppDimensions.sm,
                  ),
                  child: TextField(
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: 'Search teams or venue...',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: const Color(0xFFF5F7FA),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.md,
                        vertical: AppDimensions.md,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          AppDimensions.buttonRadius,
                        ),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppDimensions.md,
                    ),
                    itemCount: _filtered.length,
                    itemBuilder: (context, index) {
                      final match = _filtered[index];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          MatchCard(match: match),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppDimensions.sm,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton.icon(
                                    onPressed: () => _updateScore(match),
                                    icon: const Icon(Icons.edit_note, size: 18),
                                    label: const Text('Score'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: AppColors.primary,
                                      side: BorderSide(color: AppColors.divider),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: AppDimensions.sm,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          AppDimensions.buttonRadius,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: AppDimensions.sm),
                                IconButton(
                                  tooltip: 'Edit',
                                  onPressed: () => _openForm(match: match),
                                  icon: const Icon(Icons.edit_outlined),
                                  color: AppColors.primary,
                                ),
                                IconButton(
                                  tooltip: 'Delete',
                                  onPressed: () => _deleteMatch(match),
                                  icon: const Icon(Icons.delete_outline),
                                  color: Colors.red,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: AppDimensions.sm),
                        ],
                      );
                    },
                  ),
            ),
          ],
        ),
    );
  }
}

