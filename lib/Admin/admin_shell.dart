import 'package:material_ui/material_ui.dart';

import 'models/admin_models.dart';
import 'report_management/report_management.dart';
import 'user_management/user_management.dart';
import 'widgets/admin_bottom_navigation.dart';
import 'widgets/admin_header.dart';
import 'widgets/empty_state.dart';

class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _selectedIndex = 0;

  final List<CitizenReport> _reports = [];
  final List<SystemUser> _users = [];

  void _addReport(CitizenReport report) {
    setState(() {
      _reports.insert(0, report);
    });
  }

  void _addUser(SystemUser user) {
    setState(() {
      _users.insert(0, user);
    });
  }

  void _navigateTo(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _refreshDashboard() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _DashboardPage(reports: _reports, users: _users, onNavigate: _navigateTo),

      UserManagementPage(users: _users, onAddUser: _addUser),

      ReportManagementPage(
        reports: _reports,
        onAddReport: _addReport,
        onReportsChanged: _refreshDashboard,
      ),

      _GeneratePage(reports: _reports),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const AdminHeader(),
            Expanded(
              child: IndexedStack(index: _selectedIndex, children: pages),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AdminBottomNavigation(
        selectedIndex: _selectedIndex,
        onSelected: _navigateTo,
      ),
    );
  }
}

// ======================================================
// DASHBOARD
// ======================================================

class _DashboardPage extends StatelessWidget {
  const _DashboardPage({
    required this.reports,
    required this.users,
    required this.onNavigate,
  });

  final List<CitizenReport> reports;
  final List<SystemUser> users;
  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    final total = reports.length;

    final pending = reports
        .where((r) => r.status == ReportStatus.pending)
        .length;

    final inProgress = reports
        .where((r) => r.status == ReportStatus.inProgress)
        .length;

    final resolved = reports
        .where((r) => r.status == ReportStatus.resolved)
        .length;

    final rejected = reports
        .where((r) => r.status == ReportStatus.rejected)
        .length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 28),
      children: [
        const Text(
          'System Overview',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            color: Color(0xFF252222),
          ),
        ),

        const SizedBox(height: 3),

        const Text(
          'iULAT City of Salitran 1 operations summary.',
          style: TextStyle(fontSize: 11.5, color: Color(0xFF6D6666)),
        ),

        const SizedBox(height: 20),

        // QUICK ACTIONS
        const Text(
          'Quick Actions',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            Expanded(
              child: _QuickAction(
                icon: Icons.people_alt_outlined,
                label: 'Users',
                onTap: () => onNavigate(1),
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: _QuickAction(
                icon: Icons.assignment_outlined,
                label: 'Reports',
                onTap: () => onNavigate(2),
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: _QuickAction(
                icon: Icons.description_outlined,
                label: 'Generate',
                onTap: () => onNavigate(3),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // STATISTICS
        LayoutBuilder(
          builder: (context, constraints) {
            const spacing = 10.0;
            final cardWidth = (constraints.maxWidth - spacing) / 2;

            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                _StatCard(
                  width: cardWidth,
                  value: '$total',
                  label: 'Total Reports',
                  icon: Icons.assignment_outlined,
                  color: const Color(0xFF94151D),
                  foregroundColor: Colors.white,
                ),
                _StatCard(
                  width: cardWidth,
                  value: '$pending',
                  label: 'Pending Review',
                  icon: Icons.hourglass_empty,
                  color: const Color(0xFFFFC629),
                  foregroundColor: const Color(0xFF352900),
                ),
                _StatCard(
                  width: cardWidth,
                  value: '$resolved',
                  label: 'Resolved',
                  icon: Icons.check_circle_outline,
                  color: const Color(0xFF168447),
                  foregroundColor: Colors.white,
                ),
                _StatCard(
                  width: cardWidth,
                  value: '${users.length}',
                  label: 'Registered Users',
                  icon: Icons.people_alt_outlined,
                  color: Colors.white,
                  foregroundColor: const Color(0xFF94151D),
                  bordered: true,
                ),
              ],
            );
          },
        ),

        const SizedBox(height: 18),

        // REPORT STATUS
        _ReportStatusCard(
          total: total,
          pending: pending,
          inProgress: inProgress,
          resolved: resolved,
          rejected: rejected,
        ),

        const SizedBox(height: 20),

        // RECENT ACTIVITY
        const Text(
          'Recent Activity',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: Color(0xFF252222),
          ),
        ),

        const SizedBox(height: 10),

        if (reports.isEmpty)
          const AdminEmptyState(
            icon: Icons.inbox_outlined,
            title: 'No activity yet',
            message: 'Submitted reports will appear here when residents create them.',
          )
        else
          ...reports
              .take(4)
              .map(
                (report) => Card(
                  elevation: 0,
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: const BorderSide(color: Color(0xFFE7E2DF)),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFF9E5E5),
                      child: Icon(
                        Icons.assignment_outlined,
                        color: Color(0xFF94151D),
                      ),
                    ),
                    title: Text(
                      report.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                    subtitle: Text(
                      '${report.id} • ${report.status.label}',
                      style: const TextStyle(fontSize: 11),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      color: Color(0xFF94151D),
                    ),
                    onTap: () => onNavigate(2),
                  ),
                ),
              ),
      ],
    );
  }
}

// ======================================================
// QUICK ACTION BUTTON
// ======================================================

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Container(
          height: 75,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xFFE7E2DF)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: const Color(0xFF94151D), size: 23),
              const SizedBox(height: 5),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================
// STATISTIC CARD
// ======================================================

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.width,
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
    required this.foregroundColor,
    this.bordered = false,
  });

  final double width;
  final String value;
  final String label;
  final IconData icon;
  final Color color;
  final Color foregroundColor;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 91,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
        border: bordered ? Border.all(color: const Color(0xFFE7E2DF)) : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: foregroundColor,
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Icon(icon, color: foregroundColor, size: 19),
            ],
          ),
          Text(
            label,
            style: TextStyle(
              color: foregroundColor,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// REPORT STATUS CARD
// ======================================================

class _ReportStatusCard extends StatelessWidget {
  const _ReportStatusCard({
    required this.total,
    required this.pending,
    required this.inProgress,
    required this.resolved,
    required this.rejected,
  });

  final int total;
  final int pending;
  final int inProgress;
  final int resolved;
  final int rejected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: const Color(0xFFE7E2DF)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Report Status',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
              ),
              Text(
                '$total total',
                style: const TextStyle(fontSize: 11, color: Color(0xFF6D6666)),
              ),
            ],
          ),

          const SizedBox(height: 14),

          _StatusProgress(
            label: 'Pending',
            count: pending,
            total: total,
            color: const Color(0xFF94151D),
          ),

          const SizedBox(height: 12),

          _StatusProgress(
            label: 'In Progress',
            count: inProgress,
            total: total,
            color: const Color(0xFFFFC629),
          ),

          const SizedBox(height: 12),

          _StatusProgress(
            label: 'Resolved',
            count: resolved,
            total: total,
            color: const Color(0xFF168447),
          ),

          const SizedBox(height: 12),

          _StatusProgress(
            label: 'Rejected',
            count: rejected,
            total: total,
            color: const Color(0xFFB3261E),
          ),
        ],
      ),
    );
  }
}

class _StatusProgress extends StatelessWidget {
  const _StatusProgress({
    required this.label,
    required this.count,
    required this.total,
    required this.color,
  });

  final String label;
  final int count;
  final int total;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : count / total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            ),
            Text(
              '$count',
              style: const TextStyle(fontSize: 11, color: Color(0xFF6D6666)),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: const Color(0xFFF1EDEE),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}

// ======================================================
// GENERATE REPORTS PAGE
// ======================================================

class _GeneratePage extends StatefulWidget {
  const _GeneratePage({required this.reports});

  final List<CitizenReport> reports;

  @override
  State<_GeneratePage> createState() => _GeneratePageState();
}

class _GeneratePageState extends State<_GeneratePage> {
  static const Color brand = Color(0xFF94151D);

  String _reportType = 'All Reports';

  DateTime _fromDate = DateTime(DateTime.now().year, DateTime.now().month, 1);

  DateTime _toDate = DateTime.now();

  List<CitizenReport>? _generatedReports;

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }

  String _formatDateLong(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  Future<void> _selectDate(bool isFromDate) async {
    final selected = await showDatePicker(
      context: context,
      initialDate: isFromDate ? _fromDate : _toDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context)
              .copyWith(colorScheme: const ColorScheme.light(primary: brand)),
          child: child!,
        );
      },
    );

    if (selected == null || !mounted) return;

    setState(() {
      if (isFromDate) {
        _fromDate = selected;

        if (_toDate.isBefore(_fromDate)) {
          _toDate = selected;
        }
      } else {
        _toDate = selected;
      }

      _generatedReports = null;
    });
  }

  void _generateReport() {
    if (_toDate.isBefore(_fromDate)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('End date cannot be earlier than start date.'),
        ),
      );
      return;
    }

    final start = DateTime(_fromDate.year, _fromDate.month, _fromDate.day);

    final endExclusive = DateTime(_toDate.year, _toDate.month, _toDate.day + 1);

    final filtered = widget.reports.where((report) {
      final matchesDate =
          !report.createdAt.isBefore(start) &&
          report.createdAt.isBefore(endExclusive);

      final matchesType =
          _reportType == 'All Reports' || report.status.label == _reportType;

      return matchesDate && matchesType;
    }).toList();

    setState(() {
      _generatedReports = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
      children: [
        const Text(
          'Generate Reports',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            color: Color(0xFF252222),
          ),
        ),

        const SizedBox(height: 5),

        const Text(
          'Create official iULAT summaries for council review.',
          style: TextStyle(fontSize: 12, color: Color(0xFF6D6666), height: 1.5),
        ),

        const SizedBox(height: 22),

        // FILTER CARD
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: const Color(0xFFE7E2DF)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Report Type',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
              ),

              const SizedBox(height: 7),

              DropdownButtonFormField<String>(
                value: _reportType,
                isExpanded: true,
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFE7E2DF)),
                  ),
                ),
                items:
                    const [
                      'All Reports',
                      'Pending',
                      'In Progress',
                      'Resolved',
                      'Rejected',
                    ].map((type) {
                      return DropdownMenuItem<String>(
                        value: type,
                        child: Text(type, style: const TextStyle(fontSize: 12)),
                      );
                    }).toList(),
                onChanged: (value) {
                  if (value == null) return;

                  setState(() {
                    _reportType = value;
                    _generatedReports = null;
                  });
                },
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _dateField(
                      label: 'From',
                      date: _fromDate,
                      onTap: () => _selectDate(true),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _dateField(
                      label: 'To',
                      date: _toDate,
                      onTap: () => _selectDate(false),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                height: 44,
                child: FilledButton.icon(
                  onPressed: _generateReport,
                  icon: const Icon(Icons.description_outlined, size: 17),
                  label: const Text(
                    'Generate Report',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: brand,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 22),

        if (_generatedReports != null)
          _generatedSummary()
        else
          const _GenerateInformation(),
      ],
    );
  }

  // DATE SELECTOR
  Widget _dateField({
    required String label,
    required DateTime date,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 7),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(11),
          child: Container(
            height: 43,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE7E2DF)),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _formatDate(date),
                    style: const TextStyle(fontSize: 11.5),
                  ),
                ),
                const Icon(
                  Icons.calendar_month_outlined,
                  size: 16,
                  color: brand,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // GENERATED SUMMARY
  Widget _generatedSummary() {
    final reports = _generatedReports!;

    final pending = reports
        .where((r) => r.status == ReportStatus.pending)
        .length;

    final inProgress = reports
        .where((r) => r.status == ReportStatus.inProgress)
        .length;

    final resolved = reports
        .where((r) => r.status == ReportStatus.resolved)
        .length;

    final rejected = reports
        .where((r) => r.status == ReportStatus.rejected)
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Generated Summary',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),

        const SizedBox(height: 5),

        Text(
          '${_formatDateLong(_fromDate)} – ${_formatDateLong(_toDate)}',
          style: const TextStyle(fontSize: 11, color: Color(0xFF6D6666)),
        ),

        const SizedBox(height: 12),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: const Color(0xFFE7E2DF)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'TOTAL MATCHING REPORTS',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF6D6666),
                  letterSpacing: 0.5,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                '${reports.length}',
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                  color: brand,
                ),
              ),

              const Divider(height: 24),

              _summaryRow('Pending', pending),
              _summaryRow('In Progress', inProgress),
              _summaryRow('Resolved', resolved),
              _summaryRow('Rejected', rejected),
            ],
          ),
        ),

        const SizedBox(height: 12),

        if (reports.isEmpty)
          const Text(
            'No reports match the selected filters and date range.',
            style: TextStyle(fontSize: 12, color: Color(0xFF6D6666)),
          )
        else
          ...reports
              .take(10)
              .map(
                (report) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.assignment_outlined, color: brand),
                  title: Text(
                    report.title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    '${report.id} • ${report.status.label}',
                    style: const TextStyle(fontSize: 10),
                  ),
                ),
              ),
      ],
    );
  }

  Widget _summaryRow(String label, int count) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 12)),
          Text(
            '$count',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// GENERATE PAGE INFORMATION
// ======================================================

class _GenerateInformation extends StatelessWidget {
  const _GenerateInformation();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF2EFEC),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        children: [
          Icon(Icons.description_outlined, size: 29, color: Color(0xFF94151D)),
          SizedBox(height: 9),
          Text(
            'Ready to generate your report?',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 5),
          Text(
            'Select a report type and date range to view an official iULAT summary.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              height: 1.5,
              color: Color(0xFF6D6666),
            ),
          ),
        ],
      ),
    );
  }
}
