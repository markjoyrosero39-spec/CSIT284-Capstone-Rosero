import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/match_model.dart';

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
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
      ),
      title: const Text('Update Score'),
      content: SizedBox(
        width: 320,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        widget.match.teamAName,
                        style: AppTextStyles.titleMedium.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${widget.match.scoreA}',
                        style: AppTextStyles.headlineMedium.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        widget.match.teamBName,
                        style: AppTextStyles.titleMedium.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${widget.match.scoreB}',
                        style: AppTextStyles.headlineMedium.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppDimensions.md),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _scoreAController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    '-',
                    style: AppTextStyles.headlineMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
                Expanded(
                  child: TextField(
                    controller: _scoreBController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
              ],
            ),
            if (_errorText != null) ...[
              const SizedBox(height: AppDimensions.sm),
              Text(
                _errorText!,
                style: TextStyle(
                  color: AppColors.accent,
                  fontSize: 12,
                ),
              ),
            ],
            const SizedBox(height: AppDimensions.md),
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
