import 'package:flutter/material.dart';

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
    setState(() => _reports.insert(0, report));
  }

  void _addUser(SystemUser user) {
    setState(() => _users.insert(0, user));
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _DashboardPage(reports: _reports, users: _users),
      UserManagementPage(users: _users, onAddUser: _addUser),
      ReportManagementPage(reports: _reports, onAddReport: _addReport),
      const _GeneratePage(),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const AdminHeader(),
            Expanded(
              child: IndexedStack(
                index: _selectedIndex,
                children: pages,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AdminBottomNavigation(
        selectedIndex: _selectedIndex,
        onSelected: (index) => setState(() => _selectedIndex = index),
      ),
    );
  }
}

class _DashboardPage extends StatelessWidget {
  const _DashboardPage({required this.reports, required this.users});

  final List<CitizenReport> reports;
  final List<SystemUser> users;

  @override
  Widget build(BuildContext context) {
    final pending =
        reports.where((r) => r.status == ReportStatus.pending).length;
    final active =
        reports.where((r) => r.status == ReportStatus.inProgress).length;
    final resolved =
        reports.where((r) => r.status == ReportStatus.resolved).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
      children: [
        const Text('Dashboard',
            style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w800,
                color: Color(0xFF252222))),
        const Text('Overview of your barangay reports and users',
            style: TextStyle(fontSize: 11.5, color: Color(0xFF4F4949))),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _StatTile(label: 'Pending Reports', value: '$pending'),
            _StatTile(label: 'In Progress', value: '$active'),
            _StatTile(label: 'Resolved', value: '$resolved'),
            _StatTile(label: 'Users', value: '${users.length}'),
          ],
        ),
        const SizedBox(height: 22),
        const Text('Recent activity',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        const SizedBox(height: 10),
        if (reports.isEmpty && users.isEmpty)
          const AdminEmptyState(
            icon: Icons.inbox_outlined,
            title: 'No activity yet',
            message:
                'Newly created users and submitted reports will appear here.',
          )
        else
          ...reports.take(4).map((report) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFF9E5E5),
                  child: Icon(Icons.assignment, color: Color(0xFF94151D)),
                ),
                title: Text(report.title,
                    style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text('${report.id} • ${report.status.label}'),
              )),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.sizeOf(context).width - 52) / 2,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE7E2DF)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value,
                style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF252222))),
            Text(label,
                style:
                    const TextStyle(fontSize: 12, color: Color(0xFF6D6666))),
          ],
        ),
      ),
    );
  }
}

class _GeneratePage extends StatelessWidget {
  const _GeneratePage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
      children: const [
        Text('Generate Reports',
            style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w800,
                color: Color(0xFF252222))),
        Text('Create and export barangay report summaries',
            style: TextStyle(fontSize: 11.5, color: Color(0xFF4F4949))),
        SizedBox(height: 20),
        AdminEmptyState(
          icon: Icons.description_outlined,
          title: 'No generated files yet',
          message:
              'Generated summaries and downloadable reports will appear here.',
        ),
      ],
    );
  }
}
