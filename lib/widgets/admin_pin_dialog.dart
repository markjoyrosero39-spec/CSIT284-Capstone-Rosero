import 'package:flutter/material.dart';

import '../config/app_config.dart';

class AdminPinDialog extends StatefulWidget {
  const AdminPinDialog({super.key});

  @override
  State<AdminPinDialog> createState() => _AdminPinDialogState();
}

class _AdminPinDialogState extends State<AdminPinDialog> {
  final TextEditingController _controller = TextEditingController();
  bool _wrongPin = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _checkPin() {
    if (_controller.text == AppConfig.adminPin) {
      Navigator.of(context).pop(true);
    } else {
      setState(() {
        _wrongPin = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Admin Access'),
      content: TextField(
        controller: _controller,
        obscureText: true,
        keyboardType: TextInputType.number,
        autofocus: true,
        decoration: InputDecoration(
          labelText: 'Enter PIN',
          errorText: _wrongPin ? 'Incorrect PIN' : null,
          border: const OutlineInputBorder(),
        ),
        onSubmitted: (_) => _checkPin(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _checkPin,
          child: const Text('Enter'),
        ),
      ],
    );
  }
}