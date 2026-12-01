import 'package:flutter/material.dart';

import '../../core/constants/app_dimensions.dart';
import '../../core/utils/date_formatter.dart';
import '../../data/models/match_model.dart';
import '../../data/models/team.dart';

class MatchFormScreen extends StatefulWidget {
  final MatchModel? match;

  const MatchFormScreen({super.key, this.match});

  @override
  State<MatchFormScreen> createState() => _MatchFormScreenState();
}

class _MatchFormScreenState extends State<MatchFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _venueController = TextEditingController();
  String? _teamAId;
  String? _teamBId;
  late DateTime _date;
  late TimeOfDay _time;
  late MatchStatus _status;

  bool get _isEditing => widget.match != null;

  static final List<Team> _teams = [
    const Team(id: 'dragons', name: 'Dragons', shortName: 'DRG', color: '0xFF0F6B5E'),
    const Team(id: 'sharks', name: 'Sharks', shortName: 'SHK', color: '0xFFEF4444'),
    const Team(id: 'eagles', name: 'Eagles', shortName: 'EGL', color: '0xFFF59E0B'),
    const Team(id: 'tigers', name: 'Tigers', shortName: 'TGR', color: '0xFF8B5CF6'),
  ];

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
    _venueController.text = match?.venue ?? '';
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
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time,
    );
    if (picked != null) setState(() => _time = picked);
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final teamA = _teams.firstWhere((t) => t.id == _teamAId);
    final teamB = _teams.firstWhere((t) => t.id == _teamBId);
    final scheduledAt = DateTime(
      _date.year, _date.month, _date.day, _time.hour, _time.minute,
    );
    final venue = _venueController.text.trim();

    final result = widget.match != null
        ? widget.match!.copyWith(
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
        padding: const EdgeInsets.all(AppDimensions.md),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _TeamDropdown(
                label: 'Team A',
                value: _teamAId,
                onChanged: (v) => setState(() => _teamAId = v),
                validator: (v) => v == null ? 'Choose Team A.' : null,
              ),
              const SizedBox(height: AppDimensions.md),
              _TeamDropdown(
                label: 'Team B',
                value: _teamBId,
                onChanged: (v) => setState(() => _teamBId = v),
                validator: (v) {
                  if (v == null) return 'Choose Team B.';
                  if (v == _teamAId) return 'Choose two different teams.';
                  return null;
                },
              ),
              const SizedBox(height: AppDimensions.md),
              Row(
                children: [
                  Expanded(
                    child: _DateTimeButton(
                      label: 'Date',
                      icon: Icons.calendar_today,
                      value: DateFormatter.formatDate(_date),
                      onTap: _pickDate,
                    ),
                  ),
                  const SizedBox(width: AppDimensions.sm),
                  Expanded(
                    child: _DateTimeButton(
                      label: 'Time',
                      icon: Icons.access_time,
                      value: _time.format(context),
                      onTap: _pickTime,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.md),
              TextFormField(
                controller: _venueController,
                decoration: const InputDecoration(
                  labelText: 'Venue',
                  prefixIcon: Icon(Icons.location_on_outlined),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Enter a venue.';
                  return null;
                },
              ),
              const SizedBox(height: AppDimensions.md),
              DropdownButtonFormField<MatchStatus>(
                initialValue: _status,
                decoration: const InputDecoration(
                  labelText: 'Status',
                  prefixIcon: Icon(Icons.circle_outlined),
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
                onChanged: (v) {
                  if (v == null) return;
                  setState(() => _status = v);
                },
              ),
              const SizedBox(height: AppDimensions.lg),
              FilledButton(
                onPressed: _save,
                child: const Text('Save Match'),
              ),
              const SizedBox(height: AppDimensions.sm),
            ],
          ),
        ),
      ),
    );
  }
}

class _TeamDropdown extends StatelessWidget {
  final String label;
  final String? value;
  final ValueChanged<String?> onChanged;
  final String? Function(String?)? validator;

  const _TeamDropdown({
    required this.label,
    required this.value,
    required this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final teams = [
      const Team(id: 'dragons', name: 'Dragons', shortName: 'DRG', color: '0xFF0F6B5E'),
      const Team(id: 'sharks', name: 'Sharks', shortName: 'SHK', color: '0xFFEF4444'),
      const Team(id: 'eagles', name: 'Eagles', shortName: 'EGL', color: '0xFFF59E0B'),
      const Team(id: 'tigers', name: 'Tigers', shortName: 'TGR', color: '0xFF8B5CF6'),
    ];

    return DropdownButtonFormField<String>(
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.sports_basketball_outlined),
      ),
      items: [
        for (final team in teams)
          DropdownMenuItem(
            value: team.id,
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: team.colorValue.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      team.shortName,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(team.name),
              ],
            ),
          ),
      ],
      onChanged: onChanged,
      validator: validator,
    );
  }
}

class _DateTimeButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final String value;
  final VoidCallback onTap;

  const _DateTimeButton({
    required this.label,
    required this.icon,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text('$label: $value'),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: AppDimensions.md),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.inputRadius),
        ),
      ),
    );
  }
}
