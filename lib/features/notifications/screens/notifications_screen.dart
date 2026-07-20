import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_bottom_nav.dart';
import '../../../core/widgets/app_top_bar.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: 'Notifications',
              action: 'Mark all',
              onBackPressed: () => navigateBack(context, AppRoutes.home),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                itemCount: _notifications.length,
                itemBuilder: (context, index) => _NotificationCard(notification: _notifications[index]),
              ),
            ),
            const AppBottomNav(active: 'notifications'),
          ],
        ),
      ),
    );
  }
}

class _Notification {
  const _Notification({
    required this.icon,
    required this.title,
    required this.description,
    required this.time,
    required this.color,
    required this.background,
    required this.unread,
  });

  final IconData icon;
  final String title;
  final String description;
  final String time;
  final Color color;
  final Color background;
  final bool unread;
}

const _notifications = [
  _Notification(
    icon: Icons.check_circle_rounded,
    title: 'Complaint Resolved',
    description: 'Your garbage complaint #C-1027 has been resolved by the team.',
    time: '1h ago',
    color: AppColors.green,
    background: AppColors.greenBg,
    unread: true,
  ),
  _Notification(
    icon: Icons.sync_rounded,
    title: 'Status Updated',
    description: 'Water complaint #C-1042 is now In Progress.',
    time: '2h ago',
    color: AppColors.teal,
    background: AppColors.tealBg,
    unread: true,
  ),
  _Notification(
    icon: Icons.warning_rounded,
    title: 'Flood Alert — Block C',
    description: 'Emergency response team dispatched. Please avoid the area near Gate 3.',
    time: '3h ago',
    color: AppColors.red,
    background: AppColors.redBg,
    unread: false,
  ),
  _Notification(
    icon: Icons.star_rounded,
    title: 'Rate Your Experience',
    description: 'Please rate the resolution of your electricity complaint #C-1033.',
    time: '1d ago',
    color: AppColors.amber,
    background: AppColors.amberBg,
    unread: false,
  ),
  _Notification(
    icon: Icons.campaign_rounded,
    title: 'Society Notice',
    description: 'Scheduled water shutdown Saturday 8AM–12PM. Store water in advance.',
    time: '2d ago',
    color: AppColors.primary,
    background: AppColors.primaryLight,
    unread: false,
  ),
  _Notification(
    icon: Icons.auto_awesome_rounded,
    title: 'AI Confidence Update',
    description: 'Your complaint #C-1039 re-classified as Critical. Admin notified.',
    time: '3d ago',
    color: AppColors.purple,
    background: AppColors.purpleLight,
    unread: false,
  ),
];

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({required this.notification});

  final _Notification notification;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: notification.unread ? Colors.white : AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: notification.unread ? notification.color.withValues(alpha: 0x33 / 0xFF) : AppColors.gray5,
          width: 1.5,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: notification.background, borderRadius: BorderRadius.circular(14)),
            child: Icon(notification.icon, size: 20, color: notification.color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style: AppTextStyles.bodyXs.copyWith(fontWeight: FontWeight.w800, color: AppColors.gray1),
                      ),
                    ),
                    if (notification.unread) ...[
                      const SizedBox(width: 8),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
                Text(notification.description, style: AppTextStyles.caption.copyWith(color: AppColors.gray3, height: 1.5)),
                const SizedBox(height: 4),
                Text(
                  notification.time,
                  style: AppTextStyles.navLabel.copyWith(fontWeight: FontWeight.w600, color: AppColors.gray4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
