import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  final String fullName;
  final String barangay;

  const HomeScreen({
    super.key,
    this.fullName = 'Juan Dela Cruz',
    this.barangay = 'Barangay Salitran II',
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Colors sampled from the design
  static const Color maroon = Color(0xFF82110F);
  static const Color cream = Color(0xFFF9F7F3);
  static const Color darkText = Color(0xFF2B2B2B);
  static const Color greyText = Color(0xFF6F6F6F);
  static const Color border = Color(0xFFE6E2DB);

  int _currentIndex = 0;

  // Sample data. Replace with real data from your backend later.
  final List<Map<String, String>> _recentReports = [
    {
      'id': 'DAS-2026-0418',
      'status': 'In Progress',
      'title': 'Deep Pothole near Salitran Overpass',
      'info': 'Aguinaldo Hwy · Updated 2h ago',
    },
    {
      'id': 'DAS-2026-0392',
      'status': 'Resolved',
      'title': 'Unlit Streetlight at Block 4 Corner',
      'info': 'Brgy. Salitran II · Nov 27, 2026',
    },
  ];

  // ---------- HEADER ----------
  Widget _header() {
    return Container(
      color: Colors.white,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(26, 12, 26, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                'assets/images/iulat_logo_maroon.png',
                height: 32,
                fit: BoxFit.contain,
              ),
              Row(
                children: [
                  Text(
                    widget.fullName,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: maroon,
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Placeholder avatar. To use a photo, see the tips below.
                  const CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xFFE6E2DB),
                    child: Icon(Icons.person, color: greyText),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- REPORT BUTTON ----------
  Widget _reportButton() {
    return GestureDetector(
      onTap: () {
        // TODO: open Report a Concern screen
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: maroon,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.add_a_photo_outlined,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Report a Concern',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Submit a photo & pin location',
                    style: TextStyle(fontSize: 12, color: Colors.white70),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward, color: Colors.white, size: 22),
          ],
        ),
      ),
    );
  }

  // ---------- SECTION TITLE ROW ----------
  Widget _sectionHeader(String title, {String? action, VoidCallback? onTap}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: darkText,
          ),
        ),
        if (action != null)
          GestureDetector(
            onTap: onTap,
            child: Text(
              action,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: maroon,
              ),
            ),
          ),
      ],
    );
  }

  // ---------- CATEGORY CARD ----------
  Widget _categoryCard(IconData icon, String label) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          // TODO: open report form with this category preselected
        },
        child: Container(
          height: 72,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: border),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: maroon, size: 22),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: darkText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------- STATUS CHIP ----------
  Widget _statusChip(String status) {
    final bool resolved = status == 'Resolved';
    final Color bg = resolved
        ? const Color(0xFFDDF3E4)
        : const Color(0xFFFBE3E1);
    final Color fg = resolved
        ? const Color(0xFF1E7A3C)
        : const Color(0xFFB3261E);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            status,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }

  // ---------- REPORT CARD ----------
  Widget _reportCard(Map<String, String> report) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                report['id']!,
                style: const TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 12,
                  color: greyText,
                ),
              ),
              _statusChip(report['status']!),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            report['title']!,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: darkText,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            report['info']!,
            style: const TextStyle(fontSize: 12, color: greyText),
          ),
        ],
      ),
    );
  }

  // ---------- HOME TAB CONTENT ----------
  Widget _homeTab() {
    final String firstName = widget.fullName.split(' ').first;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting
          Text(
            'Mabuhay, $firstName !',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: darkText,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${widget.barangay} · Ready to help keep our city safe and clean.',
            style: const TextStyle(fontSize: 14, color: greyText, height: 1.4),
          ),
          const SizedBox(height: 18),

          _reportButton(),
          const SizedBox(height: 24),

          // Quick categories
          _sectionHeader('Quick Report Categories'),
          const SizedBox(height: 14),
          Row(
            children: [
              _categoryCard(Icons.edit_road_outlined, 'Roads'),
              const SizedBox(width: 10),
              _categoryCard(Icons.lightbulb_outline, 'Lights'),
              const SizedBox(width: 10),
              _categoryCard(Icons.water_drop_outlined, 'Drainage'),
              const SizedBox(width: 10),
              _categoryCard(Icons.delete_outline, 'Waste'),
            ],
          ),
          const SizedBox(height: 36),

          // Recent reports
          _sectionHeader(
            'Your Recent Reports',
            action: 'View All',
            onTap: () {
              setState(() => _currentIndex = 1); // jump to Reports tab
            },
          ),
          const SizedBox(height: 14),
          ..._recentReports.map(_reportCard),

          const SizedBox(height: 10),

          // City advisories
          _sectionHeader(
            'City Advisories',
            action: 'See Updates',
            onTap: () {},
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              'assets/images/advisory.png', // optional, see tips below
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                height: 150,
                width: double.infinity,
                color: const Color(0xFFE6E2DB),
                child: const Icon(
                  Icons.image_outlined,
                  size: 40,
                  color: greyText,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Placeholder for tabs you haven't designed yet
  Widget _placeholderTab(String name) {
    return Center(
      child: Text(
        '$name\n(coming soon)',
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 16, color: greyText),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tabs = <Widget>[
      _homeTab(),
      _placeholderTab('Reports'),
      _placeholderTab('Feed'),
      _placeholderTab('Notifications'),
      _placeholderTab('Profile'),
    ];

    return Scaffold(
      backgroundColor: cream,
      body: Column(
        children: [
          _header(),
          Expanded(child: tabs[_currentIndex]),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: border)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: maroon,
          unselectedItemColor: darkText,
          selectedLabelStyle: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(fontSize: 11),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.assignment_outlined),
              activeIcon: Icon(Icons.assignment),
              label: 'Reports',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.layers_outlined),
              activeIcon: Icon(Icons.layers),
              label: 'Feed',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.notifications_none),
              activeIcon: Icon(Icons.notifications),
              label: 'Notifications',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
