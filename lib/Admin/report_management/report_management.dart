import 'package:material_ui/material_ui.dart';

import '../models/admin_models.dart';
import 'pending_reports.dart';
import 'in_progress_reports.dart';
import 'resolved_reports.dart';
import 'rejected_reports.dart';
import 'report_form_dialog.dart';

class ReportManagementPage extends StatefulWidget {
  const ReportManagementPage({
    super.key,
    required this.reports,
    required this.onAddReport,
    required this.onReportsChanged,
  });

  final List<CitizenReport> reports;
  final ValueChanged<CitizenReport> onAddReport;
  final VoidCallback onReportsChanged;

  @override
  State<ReportManagementPage> createState() => _ReportManagementPageState();
}

class _ReportManagementPageState extends State<ReportManagementPage> {
  static const Color brand = Color(0xFF94151D);

  ReportStatus _selected = ReportStatus.pending;

  @override
  Widget build(BuildContext context) {
    final count = widget.reports
        .where((report) => report.status == _selected)
        .length;

    final badgeColors = _badgeColors(_selected);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F4),

      floatingActionButton: FloatingActionButton(
        backgroundColor: brand,
        foregroundColor: Colors.white,
        elevation: 3,
        onPressed: _addReport,
        child: const Icon(Icons.add),
      ),

      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 84),
        children: [
          // PAGE TITLE AND COUNT
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Expanded(
                child: Text(
                  'Report Management',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF252222),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: badgeColors.$2,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  '$count ${_selected.label}',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: badgeColors.$1,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 3),

          const Text(
            'Review incoming reports to start or reject',
            style: TextStyle(fontSize: 11.5, color: Color(0xFF4F4949)),
          ),

          const SizedBox(height: 18),

          // STATUS TABS
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: ReportStatus.values.map((status) {
                final active = status == _selected;

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: _StatusTab(
                    label: status.label,
                    selected: active,
                    onTap: () {
                      setState(() {
                        _selected = status;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 16),

          // REPORT CONTENT
          if (widget.reports.isEmpty) _noReportsYet() else _statusContent(),
        ],
      ),
    );
  }

  // STATUS CONTENT
  Widget _statusContent() {
    switch (_selected) {
      case ReportStatus.pending:
        return PendingReports(
          reports: widget.reports,
          onChanged: _handleReportChanged,
        );

      case ReportStatus.inProgress:
        return InProgressReports(
          reports: widget.reports,
          onChanged: _handleReportChanged,
        );

      case ReportStatus.resolved:
        return ResolvedReports(
          reports: widget.reports,
          onChanged: _handleReportChanged,
        );

      case ReportStatus.rejected:
        return RejectedReports(
          reports: widget.reports,
          onChanged: _handleReportChanged,
        );
    }
  }

  // REFRESH REPORTS AND DASHBOARD
  void _handleReportChanged() {
    if (!mounted) return;

    setState(() {});
    widget.onReportsChanged();
  }

  // EMPTY STATE
  Widget _noReportsYet() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22, 28, 22, 26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: const Color(0xFFE7E2DF)),
      ),
      child: const Column(
        children: [
          Icon(Icons.assignment_outlined, color: brand, size: 35),
          SizedBox(height: 10),
          Text(
            'No reports yet',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 5),
          Text(
            'Reports will appear here after one has been created.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF6D6666), fontSize: 12.5),
          ),
        ],
      ),
    );
  }

  // ADD REPORT
  void _addReport() {
    showDialog(
      context: context,
      builder: (_) => AddReportDialog(onSave: widget.onAddReport),
    );
  }

  // STATUS BADGE COLORS
  (Color, Color) _badgeColors(ReportStatus status) {
    switch (status) {
      case ReportStatus.pending:
        return (const Color(0xFF94151D), const Color(0xFFF9E5E5));

      case ReportStatus.inProgress:
        return (const Color(0xFF604500), const Color(0xFFFFE9A8));

      case ReportStatus.resolved:
        return (Colors.white, const Color(0xFF168348));

      case ReportStatus.rejected:
        return (const Color(0xFF861019), const Color(0xFFFADAD7));
    }
  }
}

// ======================================================
// CUSTOM STATUS TAB
// ======================================================

class _StatusTab extends StatelessWidget {
  const _StatusTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFF94151D) : Colors.white,
      borderRadius: BorderRadius.circular(11),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(11),
        child: Container(
          constraints: const BoxConstraints(minWidth: 82, minHeight: 38),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(11),
            border: Border.all(
              color: selected
                  ? const Color(0xFF94151D)
                  : const Color(0xFFE7E2DF),
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              color: selected ? Colors.white : const Color(0xFF514949),
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
