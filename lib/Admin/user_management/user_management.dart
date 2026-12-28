import 'package:material_ui/material_ui.dart';

import '../models/admin_models.dart';
import '../widgets/empty_state.dart';
import '../widgets/status_pill.dart';

class UserManagementPage extends StatefulWidget {
  const UserManagementPage({
    super.key,
    required this.users,
    required this.onAddUser,
  });

  final List<SystemUser> users;
  final ValueChanged<SystemUser> onAddUser;

  @override
  State<UserManagementPage> createState() => _UserManagementPageState();
}

class _UserManagementPageState extends State<UserManagementPage> {
  String _query = '';
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final visibleUsers = widget.users.where((user) {
      final matchesQuery =
          '${user.name} ${user.email}'.toLowerCase().contains(_query.toLowerCase());
      return matchesQuery && (_filter == 'All' || user.role == _filter);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F7F4),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF94151D),
        foregroundColor: Colors.white,
        onPressed: _showAddUserDialog,
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 84),
        children: [
          const Text('User Management',
              style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF252222))),
          const Text('View and manage system users',
              style: TextStyle(fontSize: 11.5, color: Color(0xFF4F4949))),
          const SizedBox(height: 20),
          TextField(
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search name or email...',
              prefixIcon: const Icon(Icons.search, size: 21),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                  borderSide: const BorderSide(color: Color(0xFFE7E2DF))),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(13),
                  borderSide: const BorderSide(color: Color(0xFFE7E2DF))),
            ),
          ),
          const SizedBox(height: 9),
          Wrap(
            spacing: 7,
            children: ['All', 'User', 'Admin'].map((role) {
              final selected = _filter == role;
              return ChoiceChip(
                label: Text(role),
                selected: selected,
                onSelected: (_) => setState(() => _filter = role),
                selectedColor: const Color(0xFF94151D),
                backgroundColor: Colors.white,
                labelStyle: TextStyle(
                  color: selected ? Colors.white : const Color(0xFF252222),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
                side: BorderSide(
                    color: selected
                        ? const Color(0xFF94151D)
                        : const Color(0xFFE7E2DF)),
                showCheckmark: false,
              );
            }).toList(),
          ),
          const SizedBox(height: 17),
          if (visibleUsers.isEmpty)
            AdminEmptyState(
              icon: Icons.people_outline,
              title:
                  widget.users.isEmpty ? 'No users yet' : 'No matching users',
              message: widget.users.isEmpty
                  ? 'Users you create will appear here in this list.'
                  : 'Try another name, email, or role filter.',
              actionLabel: widget.users.isEmpty ? 'Add first user' : null,
              onAction: widget.users.isEmpty ? _showAddUserDialog : null,
            )
          else
            ...visibleUsers.map((user) => _UserCard(user: user)),
        ],
      ),
    );
  }

  void _showAddUserDialog() {
    showDialog(
      context: context,
      builder: (_) => _AddUserDialog(onSave: widget.onAddUser),
    );
  }
}

class _UserCard extends StatelessWidget {
  const _UserCard({required this.user});

  final SystemUser user;

  @override
  Widget build(BuildContext context) {
    final initials = user.name
        .trim()
        .split(RegExp(r'\s+'))
        .take(2)
        .map((part) => part.isEmpty ? '' : part[0])
        .join()
        .toUpperCase();
    final isAdmin = user.role == 'Admin';

    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.fromLTRB(12, 11, 12, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: const Color(0xFFE7E2DF)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor:
                    isAdmin ? const Color(0xFF94151D) : const Color(0xFFF9E5E5),
                child: Text(initials,
                    style: TextStyle(
                        color: isAdmin
                            ? Colors.white
                            : const Color(0xFF94151D),
                        fontWeight: FontWeight.w700,
                        fontSize: 13)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.name,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 15)),
                    Text(user.email,
                        style: const TextStyle(
                            color: Color(0xFF6D6666), fontSize: 11.5)),
                  ],
                ),
              ),
              StatusPill(
                text: user.role,
                color: const Color(0xFF94151D),
                backgroundColor: const Color(0xFFF9E5E5),
              ),
            ],
          ),
          const Divider(height: 17, color: Color(0xFFE7E2DF)),
          Align(
            alignment: Alignment.centerLeft,
            child: SizedBox(
              height: 33,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF94151D),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text(user.name),
                    content: Text('${user.email}\nRole: ${user.role}'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                ),
                child: const Text('View',
                    style:
                        TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddUserDialog extends StatefulWidget {
  const _AddUserDialog({required this.onSave});

  final ValueChanged<SystemUser> onSave;

  @override
  State<_AddUserDialog> createState() => _AddUserDialogState();
}

class _AddUserDialogState extends State<_AddUserDialog> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  String _role = 'User';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Create user'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Full name')),
            TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration:
                    const InputDecoration(labelText: 'Email address')),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _role,
              decoration: const InputDecoration(labelText: 'Role'),
              items: const [
                DropdownMenuItem(value: 'User', child: Text('User')),
                DropdownMenuItem(value: 'Admin', child: Text('Admin')),
              ],
              onChanged: (value) =>
                  setState(() => _role = value ?? 'User'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel')),
        FilledButton(
          style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF94151D)),
          onPressed: () {
            final name = _nameController.text.trim();
            final email = _emailController.text.trim();
            if (name.isEmpty || !email.contains('@')) return;
            widget.onSave(
                SystemUser(name: name, email: email, role: _role));
            Navigator.pop(context);
          },
          child: const Text('Create user'),
        ),
      ],
    );
  }
}
