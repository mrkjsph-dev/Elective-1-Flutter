import 'package:material_ui/material_ui.dart';

import '../models/admin_models.dart';

class AddReportDialog extends StatefulWidget {
  const AddReportDialog({super.key, required this.onSave});

  final ValueChanged<CitizenReport> onSave;

  @override
  State<AddReportDialog> createState() => _AddReportDialogState();
}

class _AddReportDialogState extends State<AddReportDialog> {
  static const Color brand = Color(0xFF94151D);

  final _formKey = GlobalKey<FormState>();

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

  void _createReport() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();

    final report = CitizenReport(
      id: 'IR-${now.microsecondsSinceEpoch}',
      title: _title.text.trim(),
      reporter: _reporter.text.trim(),
      description: _description.text.trim(),
      dateLabel: 'Today',
      photoUrl: _photo.text.trim(),
      createdAt: now,
    );

    widget.onSave(report);

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: const Text(
        'Create Report',
        style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _title,
                decoration: _inputDecoration(
                  'Report title / location',
                  Icons.location_on_outlined,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter the report title or location.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: _reporter,
                decoration: _inputDecoration(
                  'Reported by',
                  Icons.person_outline,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter the reporter name.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: _description,
                maxLines: 3,
                decoration: _inputDecoration(
                  'Description',
                  Icons.description_outlined,
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Enter a report description.';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: _photo,
                decoration: _inputDecoration(
                  'Photo URL (optional)',
                  Icons.image_outlined,
                ),
                keyboardType: TextInputType.url,
              ),
            ],
          ),
        ),
      ),

      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(
            'Cancel',
            style: TextStyle(color: Color(0xFF6D6666)),
          ),
        ),

        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: brand,
            foregroundColor: Colors.white,
          ),
          onPressed: _createReport,
          child: const Text('Create Report'),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 19, color: brand),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE7E2DF)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: brand, width: 1.5),
      ),
    );
  }
}
