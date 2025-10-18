// widgets/target_input_dialog.dart
import 'package:flutter/material.dart';

class TargetInputDialog extends StatefulWidget {
  final int year;
  final int month;
  final double initialValue;

  const TargetInputDialog({
    super.key,
    required this.year,
    required this.month,
    required this.initialValue,
  });

  @override
  State<TargetInputDialog> createState() => _TargetInputDialogState();
}

class _TargetInputDialogState extends State<TargetInputDialog> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: widget.initialValue.toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Set Target for ${widget.month}/${widget.year}'),
      content: TextField(
        controller: _controller,
        keyboardType: TextInputType.number,
        decoration: const InputDecoration(
          labelText: 'Monthly Target',
          prefixText: 'Rp ',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            final value = double.tryParse(_controller.text) ?? 0;
            Navigator.pop(context, value);
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}