import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import '../models/admin_models.dart';
import '../widgets/status_pill.dart';

class ReportCard extends StatefulWidget {
  const ReportCard({super.key, required this.report, required this.onChanged});

  final CitizenReport report;
  final VoidCallback onChanged;

  @override
  State<ReportCard> createState() => _ReportCardState();
}

class _ReportCardState extends State<ReportCard> {
  static const Color brand = Color(0xFF94151D);

  bool _uploadingPhoto = false;

  CitizenReport get report => widget.report;

  @override
  Widget build(BuildContext context) {
    final colors = _colors(report.status);

    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE7E2DF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // REPORT INFORMATION
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${report.id}  ·  ${report.dateLabel}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF6D6666),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      report.title,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF252222),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _byline,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF252222),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              StatusPill(
                text: report.status.label,
                color: colors.$1,
                backgroundColor: colors.$2,
              ),
            ],
          ),

          const SizedBox(height: 12),

          // PENDING REPORT
          if (report.status == ReportStatus.pending) ...[
            _description(),

            if (report.photoUrl.isNotEmpty) ...[
              const SizedBox(height: 10),
              _networkPhoto(report.photoUrl),
            ],

            const SizedBox(height: 11),

            Row(
              children: [
                Expanded(
                  child: _action(
                    'Start Progress',
                    brand,
                    Colors.white,
                    _startProgress,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _action(
                    'Reject',
                    const Color(0xFFFADADA),
                    const Color(0xFF861019),
                    _reject,
                  ),
                ),
              ],
            ),
          ]
          // IN PROGRESS REPORT
          else if (report.status == ReportStatus.inProgress) ...[
            _description(),

            const SizedBox(height: 12),

            _action(
              _uploadingPhoto ? 'Uploading...' : 'Upload Photo & Mark Resolved',
              const Color(0xFF168348),
              Colors.white,
              _uploadingPhoto ? null : _uploadResolutionPhoto,
            ),
          ]
          // RESOLVED REPORT
          else if (report.status == ReportStatus.resolved) ...[
            _description(),

            if (report.resolutionPhotoBytes != null) ...[
              const SizedBox(height: 10),

              OutlinedButton.icon(
                onPressed: () {
                  setState(() {
                    report.isResolutionPhotoVisible =
                        !report.isResolutionPhotoVisible;
                  });
                },
                icon: Icon(
                  report.isResolutionPhotoVisible
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 15,
                ),
                label: Text(
                  report.isResolutionPhotoVisible ? 'Hide Photo' : 'Show Photo',
                  style: const TextStyle(fontSize: 11),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: brand,
                  side: const BorderSide(color: Color(0xFFE7E2DF)),
                  minimumSize: const Size(0, 32),
                ),
              ),

              if (report.isResolutionPhotoVisible) ...[
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.memory(
                    report.resolutionPhotoBytes!,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ],

            if (report.photoUrl.isNotEmpty) ...[
              const SizedBox(height: 10),
              const Text(
                'Original submitted photo',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 7),
              _networkPhoto(report.photoUrl),
            ],
          ]
          // REJECTED REPORT
          else ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFADAD7),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Reason sent to resident',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF861019),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    report.rejectionReason,
                    style: const TextStyle(
                      color: Color(0xFF861019),
                      fontSize: 13,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            _action(
              'Reopen to Pending',
              const Color(0xFFF7EEEE),
              brand,
              _reopenReport,
              border: const Color(0xFFE7E2DF),
            ),
          ],
        ],
      ),
    );
  }

  // REPORT DESCRIPTION
  Widget _description() {
    return Text(
      report.description,
      style: const TextStyle(
        color: Color(0xFF6D6666),
        fontSize: 13.5,
        height: 1.45,
      ),
    );
  }

  // REPORT BYLINE
  String get _byline {
    switch (report.status) {
      case ReportStatus.pending:
        return 'By ${report.reporter}';

      case ReportStatus.inProgress:
        return 'Crew: ${report.crew.isEmpty ? report.reporter : report.crew}';

      case ReportStatus.resolved:
        return 'Closed by ${report.crew.isEmpty ? report.reporter : report.crew}';

      case ReportStatus.rejected:
        return 'Rejected by ${report.crew.isEmpty ? 'Admin' : report.crew}';
    }
  }

  // START PROGRESS
  void _startProgress() {
    setState(() {
      report.status = ReportStatus.inProgress;
      report.crew = 'Admin Team';
    });

    widget.onChanged();
  }

  // REJECT REPORT
  Future<void> _reject() async {
    final reason = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const _RejectReportDialog(),
    );

    if (!mounted || reason == null || reason.isEmpty) {
      return;
    }

    setState(() {
      report.rejectionReason = reason;
      report.crew = 'Admin';
      report.status = ReportStatus.rejected;
    });

    widget.onChanged();
  }

  // REOPEN REPORT
  void _reopenReport() {
    setState(() {
      report.status = ReportStatus.pending;
      report.rejectionReason = '';
      report.crew = '';
    });

    widget.onChanged();
  }

  // UPLOAD RESOLUTION PHOTO
  Future<void> _uploadResolutionPhoto() async {
    final picker = ImagePicker();

    try {
      final image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 1200,
      );

      if (image == null || !mounted) return;

      setState(() {
        _uploadingPhoto = true;
      });

      final bytes = await image.readAsBytes();

      if (!mounted) return;

      setState(() {
        report.resolutionPhotoBytes = bytes;
        report.isResolutionPhotoVisible = true;
        report.status = ReportStatus.resolved;
        _uploadingPhoto = false;
      });

      widget.onChanged();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Resolution photo added. Report marked as resolved.'),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _uploadingPhoto = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Unable to upload photo: $error')));
    }
  }

  // ORIGINAL PHOTO
  Widget _networkPhoto(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        url,
        height: 150,
        width: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) {
          return Container(
            height: 90,
            width: double.infinity,
            alignment: Alignment.center,
            color: const Color(0xFFF2EFEC),
            child: const Text(
              'Unable to display photo',
              style: TextStyle(color: Color(0xFF6D6666), fontSize: 11),
            ),
          );
        },
      ),
    );
  }

  // ACTION BUTTON
  Widget _action(
    String label,
    Color background,
    Color foreground,
    VoidCallback? onPressed, {
    Color? border,
  }) {
    return SizedBox(
      height: 36,
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: background,
          foregroundColor: foreground,
          disabledBackgroundColor: background.withAlpha(150),
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 7),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: border ?? background),
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }

  // STATUS COLORS
  (Color, Color) _colors(ReportStatus status) {
    switch (status) {
      case ReportStatus.pending:
        return (const Color(0xFF94151D), const Color(0xFFF9E5E5));

      case ReportStatus.inProgress:
        return (const Color(0xFF9A6B00), const Color(0xFFFFEDB7));

      case ReportStatus.resolved:
        return (const Color(0xFF168348), const Color(0xFFE1F3E8));

      case ReportStatus.rejected:
        return (const Color(0xFF94151D), const Color(0xFFF9E5E5));
    }
  }
}

// ====================================================
// REJECTION DIALOG
// ====================================================

class _RejectReportDialog extends StatefulWidget {
  const _RejectReportDialog();

  @override
  State<_RejectReportDialog> createState() => _RejectReportDialogState();
}

class _RejectReportDialogState extends State<_RejectReportDialog> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  static const Color brand = Color(0xFF94151D);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      title: const Text(
        'Reject Report',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _controller,
          maxLines: 3,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Enter the reason sent to the resident...',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: brand, width: 1.5),
            ),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter a rejection reason.';
            }

            return null;
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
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
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              Navigator.pop(context, _controller.text.trim());
            }
          },
          child: const Text('Reject'),
        ),
      ],
    );
  }
}
