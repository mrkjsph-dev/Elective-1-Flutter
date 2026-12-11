import 'package:flutter/material.dart';
import '../models/admin_models.dart';
import 'pending_reports.dart';
import 'in_progress_reports.dart';
import 'resolved_reports.dart';
import 'rejected_reports.dart';
import 'report_form_dialog.dart';

class ReportManagementPage extends StatefulWidget {
  const ReportManagementPage({super.key, required this.reports, required this.onAddReport});
  final List<CitizenReport> reports;
  final ValueChanged<CitizenReport> onAddReport;

  @override
  State<ReportManagementPage> createState() => _ReportManagementPageState();
}

class _ReportManagementPageState extends State<ReportManagementPage> {
  ReportStatus _selected = ReportStatus.pending;

  @override
  Widget build(BuildContext context) {
    final count = widget.reports.where((r) => r.status == _selected).length;
    final isResolved = _selected == ReportStatus.resolved;
    final isActive = _selected == ReportStatus.inProgress;
    final badgeBg = isResolved ? const Color(0xFF168348) : isActive ? const Color(0xFFFFE9A8) : const Color(0xFFF9E5E5);
    final badgeFg = isResolved ? Colors.white : isActive ? const Color(0xFF604500) : const Color(0xFF94151D);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F4),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF94151D),
        foregroundColor: Colors.white,
        onPressed: _addReport,
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 84),
        children: [
          Row(children: [
            const Expanded(child: Text('Report Management', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: Color(0xFF252222)))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
              decoration: BoxDecoration(color: badgeBg, borderRadius: BorderRadius.circular(24)),
              child: Text('$count ${_selected.label}', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: badgeFg)),
            ),
          ]),
          const Text('Review incoming reports to start or reject', style: TextStyle(fontSize: 11.5, color: Color(0xFF4F4949))),
          const SizedBox(height: 18),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: ReportStatus.values.map((status) {
              final active = status == _selected;
              return Padding(
                padding: const EdgeInsets.only(right: 7),
                child: ChoiceChip(
                  label: Text(status.label),
                  selected: active,
                  onSelected: (_) => setState(() => _selected = status),
                  selectedColor: const Color(0xFF94151D),
                  backgroundColor: Colors.white,
                  labelStyle: TextStyle(color: active ? Colors.white : const Color(0xFF514949), fontSize: 11.5, fontWeight: FontWeight.w600),
                  side: BorderSide(color: active ? const Color(0xFF94151D) : const Color(0xFFE7E2DF)),
                  showCheckmark: false,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                ),
              );
            }).toList()),
          ),
          const SizedBox(height: 14),
          if (widget.reports.isEmpty)
            _noReportsYet()
          else
            _statusContent(),
        ],
      ),
    );
  }

  Widget _statusContent() {
    switch (_selected) {
      case ReportStatus.pending:
        return PendingReports(reports: widget.reports, onChanged: () => setState(() {}));
      case ReportStatus.inProgress:
        return InProgressReports(reports: widget.reports, onChanged: () => setState(() {}));
      case ReportStatus.resolved:
        return ResolvedReports(reports: widget.reports, onChanged: () => setState(() {}));
      case ReportStatus.rejected:
        return RejectedReports(reports: widget.reports, onChanged: () => setState(() {}));
    }
  }

  Widget _noReportsYet() => Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(22, 28, 22, 26),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(19), border: Border.all(color: const Color(0xFFE7E2DF))),
    child: Column(children: const [
      Icon(Icons.assignment_outlined, color: Color(0xFF94151D), size: 35),
      SizedBox(height: 10),
      Text('No reports yet', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
      SizedBox(height: 5),
      Text('Reports will appear here after one has been created.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF6D6666), fontSize: 12.5)),
    ]),
  );

  void _addReport() {
    showDialog(context: context, builder: (_) => AddReportDialog(onSave: widget.onAddReport));
  }
}
