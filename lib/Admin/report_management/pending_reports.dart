import 'package:material_ui/material_ui.dart';

import '../models/admin_models.dart';
import 'report_card.dart';

class PendingReports extends StatelessWidget {
  const PendingReports({
    super.key,
    required this.reports,
    required this.onChanged,
  });
  final List<CitizenReport> reports;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) => _ReportList(
    reports: reports.where((r) => r.status == ReportStatus.pending).toList(),
    onChanged: onChanged,
    emptyTitle: 'No pending reports',
  );
}

class _ReportList extends StatelessWidget {
  const _ReportList({
    required this.reports,
    required this.onChanged,
    required this.emptyTitle,
  });
  final List<CitizenReport> reports;
  final VoidCallback onChanged;
  final String emptyTitle;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      if (reports.isEmpty)
        _empty(emptyTitle)
      else
        ...reports.map(
          (report) => ReportCard(report: report, onChanged: onChanged),
        ),
    ],
  );
}

Widget _empty(String title) => Container(
  width: double.infinity,
  padding: const EdgeInsets.all(24),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(18),
    border: Border.all(color: const Color(0xFFE7E2DF)),
  ),
  child: Column(
    children: [
      const Icon(Icons.assignment_outlined, color: Color(0xFF94151D), size: 32),
      const SizedBox(height: 8),
      Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      const SizedBox(height: 4),
      const Text(
        'Reports will appear here after one has been created.',
        textAlign: TextAlign.center,
        style: TextStyle(color: Color(0xFF6D6666), fontSize: 12),
      ),
    ],
  ),
);
