import 'package:material_ui/material_ui.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const Color maroon = Color(0xFF82110F);
  static const Color cream = Color(0xFFF9F7F3);
  static const Color darkText = Color(0xFF2B2B2B);
  static const Color greyText = Color(0xFF777777);
  static const Color border = Color(0xFFE6E2DB);

  final List<Map<String, dynamic>> notifications = [
    {
      'title': 'Report Submitted',
      'message':
          'Your concern has been successfully submitted. '
          'We will notify you once it has been reviewed.',
      'time': '10:30 AM',
      'section': 'Today',
      'icon': Icons.check_circle_outline,
      'read': false,
    },
    {
      'title': 'Report Received',
      'message':
          'Your reported streetlight concern has been received '
          'by the barangay.',
      'time': '9:15 AM',
      'section': 'Today',
      'icon': Icons.assignment_turned_in_outlined,
      'read': false,
    },
    {
      'title': 'Report In Progress',
      'message':
          'Your road damage report is currently being handled '
          'by authorized personnel.',
      'time': 'Yesterday',
      'section': 'Yesterday',
      'icon': Icons.engineering_outlined,
      'read': true,
    },
    {
      'title': 'Barangay Announcement',
      'message':
          'Reminder: A community cleanup drive will be held '
          'this Saturday. Everyone is encouraged to participate.',
      'time': 'Dec 26',
      'section': 'Earlier',
      'icon': Icons.campaign_outlined,
      'read': true,
    },
    {
      'title': 'Report Resolved',
      'message':
          'Your previously submitted concern has been marked '
          'as resolved. Thank you for helping our community.',
      'time': 'Dec 25',
      'section': 'Earlier',
      'icon': Icons.task_alt_outlined,
      'read': true,
    },
  ];

  int get unreadCount =>
      notifications.where((item) => item['read'] == false).length;

  void markAllAsRead() {
    setState(() {
      for (final notification in notifications) {
        notification['read'] = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications marked as read.'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: maroon,
      ),
    );
  }

  void markAsRead(int index) {
    if (notifications[index]['read'] == true) return;

    setState(() {
      notifications[index]['read'] = true;
    });
  }

  void showNotificationDetails(int index) {
    final item = notifications[index];

    markAsRead(index);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: cream,
        title: Row(
          children: [
            Icon(item['icon'], color: maroon),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                item['title'],
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              item['message'],
              style: const TextStyle(
                fontSize: 13,
                height: 1.5,
                color: greyText,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '${item['section']} • ${item['time']}',
              style: const TextStyle(fontSize: 11, color: greyText),
            ),
            const SizedBox(height: 12),
            const Text(
              'Notification status: Read',
              style: TextStyle(
                fontSize: 11,
                color: Color(0xFF267A54),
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

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: darkText,
        ),
      ),
    );
  }

  Widget notificationCard(int index) {
    final item = notifications[index];
    final bool isRead = item['read'];

    return InkWell(
      onTap: () => showNotificationDetails(index),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isRead ? Colors.white : const Color(0xFFFFF9F7),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFFBE9E7),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(item['icon'], color: maroon, size: 21),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item['title'],
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: isRead
                                ? FontWeight.w500
                                : FontWeight.w700,
                            color: darkText,
                          ),
                        ),
                      ),
                      if (!isRead)
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: maroon,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item['message'],
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.5,
                      color: greyText,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['time'],
                    style: const TextStyle(fontSize: 10, color: greyText),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sections = ['Today', 'Yesterday', 'Earlier'];

    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Notifications',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w700,
                        color: darkText,
                      ),
                    ),
                  ),
                  if (unreadCount > 0)
                    TextButton(
                      onPressed: markAllAsRead,
                      child: const Text(
                        'Mark all as read',
                        style: TextStyle(
                          fontSize: 11,
                          color: maroon,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '$unreadCount unread notifications',
                  style: const TextStyle(fontSize: 12, color: greyText),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: notifications.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.notifications_none,
                            size: 48,
                            color: Color(0xFFBDB8B0),
                          ),
                          SizedBox(height: 12),
                          Text(
                            'No notifications yet',
                            style: TextStyle(fontSize: 14, color: greyText),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'We will notify you when something happens.',
                            style: TextStyle(fontSize: 11, color: greyText),
                          ),
                        ],
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 8,
                      ),
                      children: [
                        for (final section in sections) ...[
                          if (notifications.any(
                            (item) => item['section'] == section,
                          )) ...[
                            sectionTitle(section),
                            for (int i = 0; i < notifications.length; i++)
                              if (notifications[i]['section'] == section)
                                notificationCard(i),
                          ],
                        ],
                        const SizedBox(height: 20),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
