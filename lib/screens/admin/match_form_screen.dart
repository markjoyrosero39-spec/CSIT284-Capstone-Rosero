import 'package:flutter/material.dart';

import '../../models/match_model.dart';
import '../../utils/date_formatter.dart';
import '../../utils/sample_data.dart';

class MatchFormScreen extends StatefulWidget {
  final MatchModel? match;

  const MatchFormScreen({super.key, this.match});

  @override
  State<MatchFormScreen> createState() => _MatchFormScreenState();
}

class _MatchFormScreenState extends State<MatchFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _venueController;
  String? _teamAId;
  String? _teamBId;
  late DateTime _date;
  late TimeOfDay _time;
  late MatchStatus _status;

  bool get _isEditing => widget.match != null;

  @override
  void initState() {
    super.initState();
    final match = widget.match;
    final now = DateTime.now();
    final initial = match?.scheduledAt ?? DateTime(now.year, now.month, now.day, 9, 0);

    _teamAId = match?.teamAId;
    _teamBId = match?.teamBId;
    _date = DateTime(initial.year, initial.month, initial.day);
    _time = TimeOfDay.fromDateTime(initial);
    _status = match?.status ?? MatchStatus.upcoming;
    _venueController = TextEditingController(text: match?.venue ?? '');
  }

  @override
  void dispose() {
    _venueController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _date = picked;
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time,
    );
    if (picked != null) {
      setState(() {
        _time = picked;
      });
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final teamA = SampleData.teams.firstWhere((team) => team.id == _teamAId);
    final teamB = SampleData.teams.firstWhere((team) => team.id == _teamBId);
    final scheduledAt = DateTime(
      _date.year,
      _date.month,
      _date.day,
      _time.hour,
      _time.minute,
    );
    final venue = _venueController.text.trim();
    final existing = widget.match;

    final result = existing != null
        ? existing.copyWith(
            teamAId: teamA.id,
            teamBId: teamB.id,
            teamAName: teamA.name,
            teamBName: teamB.name,
            scheduledAt: scheduledAt,
            venue: venue,
            status: _status,
          )
        : MatchModel(
            id: 'm${DateTime.now().millisecondsSinceEpoch}',
            teamAId: teamA.id,
            teamBId: teamB.id,
            teamAName: teamA.name,
            teamBName: teamB.name,
            scheduledAt: scheduledAt,
            venue: venue,
            status: _status,
          );

    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Match' : 'Add Match'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                initialValue: _teamAId,
                decoration: const InputDecoration(
                  labelText: 'Team A',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final team in SampleData.teams)
                    DropdownMenuItem(value: team.id, child: Text(team.name)),
                ],
                onChanged: (value) {
                  setState(() {
                    _teamAId = value;
                  });
                },
                validator: (value) => value == null ? 'Choose Team A.' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _teamBId,
                decoration: const InputDecoration(
                  labelText: 'Team B',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final team in SampleData.teams)
                    DropdownMenuItem(value: team.id, child: Text(team.name)),
                ],
                onChanged: (value) {
                  setState(() {
                    _teamBId = value;
                  });
                },
                validator: (value) {
                  if (value == null) return 'Choose Team B.';
                  if (value == _teamAId) return 'Choose two different teams.';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.calendar_today),
                label: Text('Date: ${DateFormatter.formatDate(_date)}'),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: _pickTime,
                icon: const Icon(Icons.schedule),
                label: Text('Time: ${_time.format(context)}'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _venueController,
                decoration: const InputDecoration(
                  labelText: 'Venue',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter a venue.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<MatchStatus>(
                initialValue: _status,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: MatchStatus.upcoming,
                    child: Text('Upcoming'),
                  ),
                  DropdownMenuItem(
                    value: MatchStatus.live,
                    child: Text('Live'),
                  ),
                  DropdownMenuItem(
                    value: MatchStatus.finished,
                    child: Text('Finished'),
                  ),
                ],
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    _status = value;
                  });
                },
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _save,
                child: const Text('Save Match'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}