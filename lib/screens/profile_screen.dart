import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatefulWidget {
  final String fullName;
  final String barangay;

  // Connect this callback to your actual login/logout flow later.
  final VoidCallback? onLogout;

  const ProfileScreen({
    super.key,
    this.fullName = 'Juan Dela Cruz',
    this.barangay = 'Barangay Salitran II',
    this.onLogout,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const Color maroon = Color(0xFF82110F);
  static const Color cream = Color(0xFFF9F7F3);
  static const Color darkText = Color(0xFF2B2B2B);
  static const Color greyText = Color(0xFF777777);
  static const Color border = Color(0xFFE6E2DB);

  late String fullName;
  late String barangay;

  String email = 'juan.delacruz@email.com';
  String contactNumber = '0912 345 6789';
  String purok = 'Purok 2';

  bool pushNotifications = true;
  bool reportUpdates = true;
  bool announcements = true;
  bool emailNotifications = false;

  @override
  void initState() {
    super.initState();
    fullName = widget.fullName;
    barangay = widget.barangay;
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: maroon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          children: [
            _buildProfileCard(),

            const SizedBox(height: 25),

            _buildSectionTitle('Account'),

            _buildMenuCard([
              _menuItem(
                Icons.person_outline,
                'Personal Information',
                'Manage your profile details',
                _showPersonalInformation,
              ),
              _menuItem(
                Icons.location_on_outlined,
                'Barangay Information',
                'Your registered barangay',
                _showBarangayInformation,
              ),
              _menuItem(
                Icons.phone_outlined,
                'Contact Information',
                'Manage your contact details',
                _showContactInformation,
              ),
            ]),

            const SizedBox(height: 22),

            _buildSectionTitle('Settings'),

            _buildMenuCard([
              _menuItem(
                Icons.lock_outline,
                'Privacy and Security',
                'Manage your account security',
                _showPrivacySettings,
              ),
              _menuItem(
                Icons.notifications_none,
                'Notification Settings',
                'Manage your notifications',
                _showNotificationSettings,
              ),
            ]),

            const SizedBox(height: 22),

            _buildSectionTitle('Support'),

            _buildMenuCard([
              _menuItem(
                Icons.help_outline,
                'Help and Support',
                'Get assistance with iULAT',
                _showHelpAndSupport,
              ),
              _menuItem(
                Icons.info_outline,
                'About iULAT',
                'Learn more about the application',
                _showAbout,
              ),
            ]),

            const SizedBox(height: 25),

            _buildLogoutButton(context),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                'iULAT • Version 1.0.0',
                style: TextStyle(fontSize: 12, color: greyText),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // PROFILE CARD

  Widget _buildProfileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: border),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 43,
            backgroundColor: Color(0xFFF5E9E6),
            child: Icon(Icons.person, size: 48, color: maroon),
          ),

          const SizedBox(height: 17),

          Text(
            fullName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: darkText,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            'Registered Resident',
            style: TextStyle(fontSize: 13, color: greyText),
          ),

          const SizedBox(height: 13),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF8EEEE),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.location_on, color: maroon, size: 15),
                const SizedBox(width: 5),
                Text(
                  barangay,
                  style: const TextStyle(
                    color: maroon,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 19),

          SizedBox(
            width: double.infinity,
            height: 47,
            child: OutlinedButton.icon(
              onPressed: _showEditProfile,
              icon: const Icon(Icons.edit_outlined, size: 17),
              label: const Text('Edit Profile'),
              style: OutlinedButton.styleFrom(
                foregroundColor: maroon,
                side: const BorderSide(color: maroon),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // EDIT PROFILE

  void _showEditProfile() {
    final nameController = TextEditingController(text: fullName);
    final emailController = TextEditingController(text: email);
    final contactController = TextEditingController(text: contactNumber);
    final purokController = TextEditingController(text: purok);

    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: cream,
        title: const Text(
          'Edit Profile',
          style: TextStyle(color: maroon, fontWeight: FontWeight.bold),
        ),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _editField(
                  nameController,
                  'Full Name',
                  icon: Icons.person_outline,
                ),
                const SizedBox(height: 12),
                _editField(
                  emailController,
                  'Email Address',
                  icon: Icons.email_outlined,
                  validator: (value) {
                    if (value == null ||
                        !RegExp(r'^[^@]+@[^@]+\.[^@]+$')
                            .hasMatch(value.trim())) {
                      return 'Enter a valid email address.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                _editField(
                  contactController,
                  'Contact Number',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 12),
                _editField(
                  purokController,
                  'Purok / Street',
                  icon: Icons.location_on_outlined,
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel', style: TextStyle(color: greyText)),
          ),
          ElevatedButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;

              if (nameController.text.trim().isEmpty ||
                  contactController.text.trim().isEmpty ||
                  purokController.text.trim().isEmpty) {
                _showMessage('Please complete all required fields.');
                return;
              }

              setState(() {
                fullName = nameController.text.trim();
                email = emailController.text.trim();
                contactNumber = contactController.text.trim();
                purok = purokController.text.trim();
              });

              Navigator.pop(dialogContext);
              _showMessage('Profile updated successfully!');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: maroon,
              foregroundColor: Colors.white,
            ),
            child: const Text('Save Changes'),
          ),
        ],
      ),
    ).then((_) {
      nameController.dispose();
      emailController.dispose();
      contactController.dispose();
      purokController.dispose();
    });
  }

  Widget _editField(
    TextEditingController controller,
    String label, {
    IconData? icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator:
          validator ??
          (value) {
            if (value == null || value.trim().isEmpty) {
              return 'This field is required.';
            }
            return null;
          },
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: icon != null ? Icon(icon, color: maroon, size: 20) : null,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: maroon),
        ),
      ),
    );
  }

  // PERSONAL INFORMATION

  void _showPersonalInformation() {
    _showInformationPage(
      title: 'Personal Information',
      icon: Icons.person_outline,
      children: [
        _informationRow('Full Name', fullName),
        _informationRow('Account Type', 'Registered Resident'),
        _informationRow('Email Address', email),
        _informationRow('Contact Number', contactNumber),
      ],
      showEditButton: true,
      onEdit: _showEditProfile,
    );
  }

  // BARANGAY INFORMATION

  void _showBarangayInformation() {
    _showInformationPage(
      title: 'Barangay Information',
      icon: Icons.location_on_outlined,
      children: [
        _informationRow('Registered Barangay', barangay),
        _informationRow('Purok / Street', purok),
        _informationRow('Municipality', 'Dasmariñas'),
        _informationRow('Province', 'Cavite'),
        _informationRow('Account Status', 'Registered Resident'),
      ],
    );
  }

  // CONTACT INFORMATION

  void _showContactInformation() {
    _showInformationPage(
      title: 'Contact Information',
      icon: Icons.phone_outlined,
      children: [
        _informationRow('Email Address', email),
        _informationRow('Mobile Number', contactNumber),
        _informationRow('Barangay', barangay),
      ],
      showEditButton: true,
      onEdit: _showEditProfile,
    );
  }

  // REUSABLE INFORMATION DIALOG

  void _showInformationPage({
    required String title,
    required IconData icon,
    required List<Widget> children,
    bool showEditButton = false,
    VoidCallback? onEdit,
  }) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: cream,
        title: Row(
          children: [
            Icon(icon, color: maroon),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: maroon,
                ),
              ),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close', style: TextStyle(color: greyText)),
          ),
          if (showEditButton)
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                onEdit?.call();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: maroon,
                foregroundColor: Colors.white,
              ),
              child: const Text('Edit'),
            ),
        ],
      ),
    );
  }

  Widget _informationRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, color: greyText)),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: darkText,
            ),
          ),
          const SizedBox(height: 8),
          const Divider(height: 1, color: border),
        ],
      ),
    );
  }

  // PRIVACY AND SECURITY

  void _showPrivacySettings() {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    bool obscureCurrent = true;
    bool obscureNew = true;
    bool obscureConfirm = true;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: cream,
              title: const Text(
                'Privacy and Security',
                style: TextStyle(color: maroon, fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Change Password',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: darkText,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _passwordField(
                      currentPasswordController,
                      'Current Password',
                      obscureCurrent,
                      () => setDialogState(() {
                        obscureCurrent = !obscureCurrent;
                      }),
                    ),
                    const SizedBox(height: 12),
                    _passwordField(
                      newPasswordController,
                      'New Password',
                      obscureNew,
                      () => setDialogState(() {
                        obscureNew = !obscureNew;
                      }),
                    ),
                    const SizedBox(height: 12),
                    _passwordField(
                      confirmPasswordController,
                      'Confirm New Password',
                      obscureConfirm,
                      () => setDialogState(() {
                        obscureConfirm = !obscureConfirm;
                      }),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Password changes are for frontend demonstration only. '
                      'Actual password verification requires backend authentication.',
                      style: TextStyle(fontSize: 10, color: greyText),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Close', style: TextStyle(color: greyText)),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (currentPasswordController.text.isEmpty ||
                        newPasswordController.text.isEmpty ||
                        confirmPasswordController.text.isEmpty) {
                      _showMessage('Please complete all password fields.');
                      return;
                    }

                    if (newPasswordController.text.length < 8) {
                      _showMessage(
                        'New password must have at least 8 characters.',
                      );
                      return;
                    }

                    if (newPasswordController.text !=
                        confirmPasswordController.text) {
                      _showMessage('Passwords do not match.');
                      return;
                    }

                    Navigator.pop(dialogContext);
                    _showMessage(
                      'Password verification requires backend integration.',
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: maroon,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Continue'),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      currentPasswordController.dispose();
      newPasswordController.dispose();
      confirmPasswordController.dispose();
    });
  }

  Widget _passwordField(
    TextEditingController controller,
    String label,
    bool obscure,
    VoidCallback toggle,
  ) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        suffixIcon: IconButton(
          onPressed: toggle,
          icon: Icon(
            obscure ? Icons.visibility_off : Icons.visibility,
            color: greyText,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: maroon),
        ),
      ),
    );
  }

  // NOTIFICATION SETTINGS

  void _showNotificationSettings() {
    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            backgroundColor: cream,
            title: const Text(
              'Notification Settings',
              style: TextStyle(color: maroon, fontWeight: FontWeight.bold),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _settingSwitch(
                  'Push Notifications',
                  'Receive app notifications',
                  pushNotifications,
                  (value) {
                    setDialogState(() {
                      pushNotifications = value;
                      if (!value) {
                        reportUpdates = false;
                        announcements = false;
                      }
                    });
                    setState(() {});
                  },
                ),
                const Divider(color: border),
                _settingSwitch(
                  'Report Updates',
                  'Receive updates about your reports',
                  reportUpdates,
                  (value) {
                    setDialogState(() {
                      reportUpdates = value;
                      if (value) pushNotifications = true;
                    });
                    setState(() {});
                  },
                  enabled: pushNotifications,
                ),
                const Divider(color: border),
                _settingSwitch(
                  'Announcements',
                  'Receive barangay announcements',
                  announcements,
                  (value) {
                    setDialogState(() {
                      announcements = value;
                      if (value) pushNotifications = true;
                    });
                    setState(() {});
                  },
                  enabled: pushNotifications,
                ),
                const Divider(color: border),
                _settingSwitch(
                  'Email Notifications',
                  'Receive updates through email',
                  emailNotifications,
                  (value) {
                    setDialogState(() {
                      emailNotifications = value;
                    });
                    setState(() {});
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Done', style: TextStyle(color: maroon)),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _settingSwitch(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged, {
    bool enabled = true,
  }) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      activeThumbColor: maroon,
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: darkText,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 10, color: greyText),
      ),
      value: value,
      onChanged: enabled ? onChanged : null,
    );
  }

  // HELP AND SUPPORT

  void _showHelpAndSupport() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: cream,
        title: const Text(
          'Help and Support',
          style: TextStyle(color: maroon, fontWeight: FontWeight.bold),
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Need assistance using iULAT?',
              style: TextStyle(fontWeight: FontWeight.w600, color: darkText),
            ),
            SizedBox(height: 12),
            Text(
              'For concerns regarding your reports, account, or the application, '
              'please visit your barangay office or contact the authorized barangay personnel.',
              style: TextStyle(fontSize: 13, height: 1.5, color: greyText),
            ),
            SizedBox(height: 12),
            Text(
              'iULAT Resident Support',
              style: TextStyle(
                fontSize: 12,
                color: maroon,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close', style: TextStyle(color: maroon)),
          ),
        ],
      ),
    );
  }

  // ABOUT iULAT

  void _showAbout() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: cream,
        title: const Text(
          'About iULAT',
          style: TextStyle(color: maroon, fontWeight: FontWeight.bold),
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 35,
              backgroundColor: Color(0xFFF5E9E6),
              child: Icon(Icons.campaign_outlined, size: 38, color: maroon),
            ),
            SizedBox(height: 15),
            Text(
              'iULAT',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: maroon,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'iULAT is a community reporting application designed to help residents '
              'report local concerns and stay updated on barangay-related matters.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, height: 1.5, color: greyText),
            ),
            SizedBox(height: 12),
            Text(
              'Version 1.0.0',
              style: TextStyle(fontSize: 11, color: greyText),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close', style: TextStyle(color: maroon)),
          ),
        ],
      ),
    );
  }

  // LOGOUT

  Widget _buildLogoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton.icon(
        onPressed: () => _confirmLogout(context),
        icon: const Icon(Icons.logout, size: 19),
        label: const Text(
          'Log Out',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: maroon,
          side: const BorderSide(color: maroon),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: cream,
        title: const Text(
          'Log Out',
          style: TextStyle(color: maroon, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Are you sure you want to log out of your account?',
          style: TextStyle(color: darkText, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel', style: TextStyle(color: greyText)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);

              if (widget.onLogout != null) {
                widget.onLogout!();
              } else {
                _showMessage(
                  'Logout confirmed. Connect the login navigation to finish logout.',
                );
              }
            },
            child: const Text(
              'Log Out',
              style: TextStyle(color: maroon, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  // REUSABLE UI COMPONENTS

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 11),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: darkText,
        ),
      ),
    );
  }

  Widget _buildMenuCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Column(children: children),
    );
  }

  Widget _menuItem(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      leading: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: const Color(0xFFF8EEEE),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Icon(icon, color: maroon, size: 21),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: darkText,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 11, color: greyText),
      ),
      trailing: const Icon(Icons.chevron_right, color: greyText),
    );
  }
}
