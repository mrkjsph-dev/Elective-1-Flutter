import 'package:flutter/material.dart';
import '../models/admin_models.dart';

class AddReportDialog extends StatefulWidget {
  const AddReportDialog({super.key, required this.onSave});
  final ValueChanged<CitizenReport> onSave;

  @override
  State<AddReportDialog> createState() => _AddReportDialogState();
}

class _AddReportDialogState extends State<AddReportDialog> {
  final _title = TextEditingController();
  final _reporter = TextEditingController();
  final _description = TextEditingController();
  final _photo = TextEditingController();

  @override
  void dispose() {
    _title.dispose();
    _reporter.dispose();
    _description.dispose();
    _photo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Create report'),
    content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
      TextField(controller: _title, decoration: const InputDecoration(labelText: 'Report title / location')),
      TextField(controller: _reporter, decoration: const InputDecoration(labelText: 'Reported by')),
      TextField(controller: _description, maxLines: 3, decoration: const InputDecoration(labelText: 'Description')),
      TextField(controller: _photo, decoration: const InputDecoration(labelText: 'Photo URL (optional)')),
    ])),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
      FilledButton(
        style: FilledButton.styleFrom(backgroundColor: const Color(0xFF94151D)),
        onPressed: () {
          final title = _title.text.trim();
          final reporter = _reporter.text.trim();
          final description = _description.text.trim();
          if (title.isEmpty || reporter.isEmpty || description.isEmpty) return;
          final id = 'IR-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
          widget.onSave(CitizenReport(
            id: '#$id', title: title, reporter: reporter, description: description,
            dateLabel: 'Today', photoUrl: _photo.text.trim(),
          ));
          Navigator.pop(context);
        },
        child: const Text('Create report'),
      ),
    ],
  );
}
