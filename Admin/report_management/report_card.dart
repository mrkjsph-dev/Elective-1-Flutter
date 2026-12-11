import 'package:flutter/material.dart';
import '../models/admin_models.dart';
import '../widgets/status_pill.dart';

class ReportCard extends StatelessWidget {
  const ReportCard({super.key, required this.report, required this.onChanged});
  final CitizenReport report;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = _colors(report.status);
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE7E2DF)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${report.id}  ·  ${report.dateLabel}',
                style: const TextStyle(fontSize: 11.5, color: Color(0xFF6D6666), fontWeight: FontWeight.w500)),
            const SizedBox(height: 5),
            Text(report.title, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700, color: Color(0xFF252222))),
            const SizedBox(height: 2),
            Text(_byline, style: const TextStyle(fontSize: 11.5, color: Color(0xFF252222))),
          ])),
          StatusPill(text: report.status.label, color: colors.$1, backgroundColor: colors.$2),
        ]),
        const SizedBox(height: 12),
        if (report.status == ReportStatus.pending) ...[
          Text(report.description, style: const TextStyle(color: Color(0xFF6D6666), fontSize: 13.5, height: 1.45)),
          if (report.photoUrl.isNotEmpty) ...[
            const SizedBox(height: 10),
            _Photo(url: report.photoUrl),
          ],
          const SizedBox(height: 11),
          Row(children: [
            Expanded(child: _action('▶  Start Progress', const Color(0xFF94151D), Colors.white, () {
              report.status = ReportStatus.inProgress;
              report.crew = 'Admin Team';
              onChanged();
            })),
            const SizedBox(width: 8),
            Expanded(child: _action('×  Reject', const Color(0xFFFADADA), const Color(0xFF861019), () => _reject(context))),
          ]),
        ] else if (report.status == ReportStatus.inProgress) ...[
          Text(report.description, style: const TextStyle(color: Color(0xFF6D6666), fontSize: 13.5, height: 1.45)),
          const SizedBox(height: 12),
          _action('▧  Upload Photo & Mark Resolved', const Color(0xFF168348), Colors.white, () {
            report.status = ReportStatus.resolved;
            onChanged();
          }),
        ] else if (report.status == ReportStatus.resolved) ...[
          if (report.photoUrl.isNotEmpty) ...[
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.visibility_outlined, size: 15),
              label: const Text('Hide Photo', style: TextStyle(fontSize: 11)),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF94151D),
                side: const BorderSide(color: Color(0xFFE7E2DF)),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                minimumSize: const Size(0, 30),
              ),
            ),
            const SizedBox(height: 8),
            _Photo(url: report.photoUrl, height: 130),
          ] else
            Text(report.description, style: const TextStyle(color: Color(0xFF6D6666), fontSize: 13.5, height: 1.45)),
        ] else ...[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0xFFFADAD7), borderRadius: BorderRadius.circular(12)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Reason sent to resident', style: TextStyle(fontWeight: FontWeight.w700, color: Color(0xFF861019), fontSize: 12)),
              const SizedBox(height: 5),
              Text(report.rejectionReason, style: const TextStyle(color: Color(0xFF861019), fontSize: 13, height: 1.35)),
            ]),
          ),
          const SizedBox(height: 10),
          _action('↶  Reopen to Pending', const Color(0xFFF7EEEE), const Color(0xFF94151D), () {
            report.status = ReportStatus.pending;
            onChanged();
          }, border: const Color(0xFFE7E2DF)),
        ],
      ]),
    );
  }

  String get _byline {
    switch (report.status) {
      case ReportStatus.pending: return 'By ${report.reporter}';
      case ReportStatus.inProgress: return 'Crew: ${report.crew.isEmpty ? report.reporter : report.crew}';
      case ReportStatus.resolved: return 'Closed by ${report.crew.isEmpty ? report.reporter : report.crew}';
      case ReportStatus.rejected: return 'Rejected by ${report.crew.isEmpty ? 'Admin' : report.crew}';
    }
  }

  void _reject(BuildContext context) {
    final controller = TextEditingController();
    showDialog(context: context, builder: (dialogContext) => AlertDialog(
      title: const Text('Reject report'),
      content: TextField(controller: controller, maxLines: 3,
        decoration: const InputDecoration(hintText: 'Enter the reason sent to the resident...')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: const Color(0xFF94151D)),
          onPressed: () {
            if (controller.text.trim().isEmpty) return;
            report.rejectionReason = controller.text.trim();
            report.crew = 'Admin';
            report.status = ReportStatus.rejected;
            Navigator.pop(dialogContext);
            onChanged();
          },
          child: const Text('Reject'),
        ),
      ],
    )).then((_) => controller.dispose());
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.url, this.height = 150});
  final String url;
  final double height;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: Image.network(url, height: height, width: double.infinity, fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => const SizedBox.shrink()),
  );
}

Widget _action(String label, Color background, Color foreground, VoidCallback onPressed, {Color? border}) {
  return SizedBox(
    height: 34,
    width: double.infinity,
    child: FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: background, foregroundColor: foreground, elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: border ?? background)),
      ),
      child: FittedBox(fit: BoxFit.scaleDown, child: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700))),
    ),
  );
}

(Color, Color) _colors(ReportStatus status) {
  switch (status) {
    case ReportStatus.pending: return (const Color(0xFF94151D), const Color(0xFFF9E5E5));
    case ReportStatus.inProgress: return (const Color(0xFF9A6B00), const Color(0xFFFFEDB7));
    case ReportStatus.resolved: return (const Color(0xFF168348), const Color(0xFFE1F3E8));
    case ReportStatus.rejected: return (const Color(0xFF94151D), const Color(0xFFF9E5E5));
  }
}
