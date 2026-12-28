import 'package:material_ui/material_ui.dart';

import '../models/admin_models.dart';
import 'report_card.dart';

class RejectedReports extends StatelessWidget {
  const RejectedReports({
    super.key,
    required this.reports,
    required this.onChanged,
  });
  final List<CitizenReport> reports;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final filtered = reports
        .where((r) => r.status == ReportStatus.rejected)
        .toList();
    if (filtered.isEmpty) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE7E2DF)),
        ),
        child: Column(
          children: const [
            Icon(Icons.assignment_outlined, color: Color(0xFF94151D), size: 32),
            SizedBox(height: 8),
            Text(
              'No rejected reports',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 4),
            Text(
              'Reports will appear here when their status changes.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF6D6666), fontSize: 12),
            ),
          ],
        ),
      );
    }
    return Column(
      children: filtered
          .map((r) => ReportCard(report: r, onChanged: onChanged))
          .toList(),
    );
  }
}
