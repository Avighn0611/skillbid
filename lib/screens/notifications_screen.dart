import 'package:flutter/material.dart';
import '../theme.dart';

// Dummy notifications — swap with backend later
final List<Map<String, dynamic>> _dummyNotifications = [
  {
    'title': 'New Bid Received',
    'body': 'Rajan Mehta placed a bid of ₹24,500 on your Terrace Waterproofing project.',
    'time': '2 min ago',
    'icon': Icons.gavel,
    'color': Color(0xFF0D9488),
    'read': false,
  },
  {
    'title': 'Bid Accepted',
    'body': 'Your project "Modular Kitchen Setup" has been assigned to a worker.',
    'time': '1 hr ago',
    'icon': Icons.check_circle_outline,
    'color': Color(0xFF059669),
    'read': false,
  },
  {
    'title': 'New Message',
    'body': 'Suresh D. sent you a message regarding the bathroom remodel.',
    'time': '3 hrs ago',
    'icon': Icons.chat_bubble_outline,
    'color': Color(0xFF2563EB),
    'read': true,
  },
  {
    'title': 'Project Update',
    'body': 'Milestone "Surface Preparation" has been marked complete.',
    'time': 'Yesterday',
    'icon': Icons.timeline,
    'color': Color(0xFFD97706),
    'read': true,
  },
  {
    'title': 'Payment Reminder',
    'body': 'A payment of ₹12,000 is due for the Painting project.',
    'time': '2 days ago',
    'icon': Icons.payment_outlined,
    'color': Color(0xFF9333EA),
    'read': true,
  },
  {
    'title': 'Worker Review',
    'body': 'Don\'t forget to rate Rajan Mehta for the completed waterproofing job.',
    'time': '3 days ago',
    'icon': Icons.star_outline,
    'color': Color(0xFFD97706),
    'read': true,
  },
];

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<Map<String, dynamic>> _notifications;

  @override
  void initState() {
    super.initState();
    _notifications = _dummyNotifications.map((n) => Map<String, dynamic>.from(n)).toList();
  }

  int get _unreadCount => _notifications.where((n) => n['read'] == false).length;

  void _markAllRead() {
    setState(() {
      for (final n in _notifications) {
        n['read'] = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.bg,
      appBar: AppBar(
        backgroundColor: context.surface,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Notifications',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: context.onSurface,
              ),
            ),
            if (_unreadCount > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: context.teal,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$_unreadCount',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (_unreadCount > 0)
            TextButton(
              onPressed: _markAllRead,
              child: Text(
                'Mark all read',
                style: TextStyle(fontSize: 12, color: context.teal),
              ),
            ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: context.border, height: 1),
        ),
      ),
      body: _notifications.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.notifications_none, size: 48, color: context.border),
                  const SizedBox(height: 12),
                  Text('No notifications', style: TextStyle(color: context.tertiary)),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _notifications.length,
              separatorBuilder: (context, _) =>
                  Divider(height: 1, color: context.border, indent: 72, endIndent: 16),
              itemBuilder: (context, i) {
                final n = _notifications[i];
                return _NotifTile(
                  notification: n,
                  onTap: () => setState(() => n['read'] = true),
                );
              },
            ),
    );
  }
}

class _NotifTile extends StatelessWidget {
  final Map<String, dynamic> notification;
  final VoidCallback onTap;

  const _NotifTile({required this.notification, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final read = notification['read'] as bool;
    final color = notification['color'] as Color;

    return InkWell(
      onTap: onTap,
      child: Container(
        color: read ? Colors.transparent : context.teal.withAlpha(8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: color.withAlpha(20),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(notification['icon'] as IconData, size: 20, color: color),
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
                          notification['title'] as String,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: read ? FontWeight.w500 : FontWeight.w700,
                            color: context.onSurface,
                          ),
                        ),
                      ),
                      Text(
                        notification['time'] as String,
                        style: TextStyle(fontSize: 11, color: context.tertiary),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    notification['body'] as String,
                    style: TextStyle(
                      fontSize: 12,
                      color: context.secondary,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            if (!read) ...[
              const SizedBox(width: 8),
              Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(top: 4),
                decoration: BoxDecoration(
                  color: context.teal,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
