import 'package:flutter/material.dart';

import '../models/match_model.dart';

class ScoreUpdateDialog extends StatefulWidget {
  final MatchModel match;

  const ScoreUpdateDialog({super.key, required this.match});

  @override
  State<ScoreUpdateDialog> createState() => _ScoreUpdateDialogState();
}

class _ScoreUpdateDialogState extends State<ScoreUpdateDialog> {
  late final TextEditingController _scoreAController;
  late final TextEditingController _scoreBController;
  late MatchStatus _status;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _scoreAController = TextEditingController(text: '${widget.match.scoreA}');
    _scoreBController = TextEditingController(text: '${widget.match.scoreB}');
    _status = widget.match.status;
  }

  @override
  void dispose() {
    _scoreAController.dispose();
    _scoreBController.dispose();
    super.dispose();
  }

  void _save() {
    final scoreA = int.tryParse(_scoreAController.text.trim());
    final scoreB = int.tryParse(_scoreBController.text.trim());

    if (scoreA == null || scoreB == null || scoreA < 0 || scoreB < 0) {
      setState(() {
        _errorText = 'Enter whole numbers, 0 or higher.';
      });
      return;
    }

    final updated = widget.match.copyWith(
      scoreA: scoreA,
      scoreB: scoreB,
      status: _status,
      updatedAt: DateTime.now(),
    );

    Navigator.of(context).pop(updated);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: const Text('Update Score'),
      content: SizedBox(
        width: 320,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.match.teamAName,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.match.teamBName,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleSmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _scoreAController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    '-',
                    style: theme.textTheme.headlineSmall,
                  ),
                ),
                Expanded(
                  child: TextField(
                    controller: _scoreBController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            if (_errorText != null) ...[
              const SizedBox(height: 8),
              Text(
                _errorText!,
                style: TextStyle(color: theme.colorScheme.error),
              ),
            ],
            const SizedBox(height: 16),
            SegmentedButton<MatchStatus>(
              segments: const [
                ButtonSegment(
                  value: MatchStatus.upcoming,
                  label: Text('Upcoming'),
                ),
                ButtonSegment(
                  value: MatchStatus.live,
                  label: Text('Live'),
                ),
                ButtonSegment(
                  value: MatchStatus.finished,
                  label: Text('Finished'),
                ),
              ],
              selected: {_status},
              onSelectionChanged: (selection) {
                setState(() {
                  _status = selection.first;
                });
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _save,
          child: const Text('Save'),
        ),
      ],
    );
  }
}