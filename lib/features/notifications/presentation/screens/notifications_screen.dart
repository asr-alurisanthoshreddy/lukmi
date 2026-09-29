import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/notifications/models/app_notification.dart';
import 'package:lukmi/features/notifications/presentation/providers/notification_provider.dart';
import 'package:lukmi/features/notifications/presentation/widgets/notification_tile.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  @override
  Widget build(BuildContext context) {
    final notificationState = ref.watch(notificationProvider);
    final notificationNotifier = ref.read(notificationProvider.notifier);
    final notifications = notificationState.notifications;

    final todayNotifs = <AppNotification>[];
    final yesterdayNotifs = <AppNotification>[];
    final earlierNotifs = <AppNotification>[];

    final now = DateTime.now();
    for (final notif in notifications) {
      final diff = now.difference(notif.createdAt);
      if (diff.inHours < 24 && now.day == notif.createdAt.day) {
        todayNotifs.add(notif);
      } else if (diff.inHours < 48 && (now.day - notif.createdAt.day == 1 || diff.inDays == 1)) {
        yesterdayNotifs.add(notif);
      } else {
        earlierNotifs.add(notif);
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryText),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
      ),
      body: notificationState.isLoading
          ? const Center(child: CircularProgressIndicator(color: AppColors.pink))
          : notifications.isEmpty
              ? const Center(
                  child: Text(
                    'No notifications yet',
                    style: TextStyle(color: AppColors.mutedText, fontSize: 14),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () => notificationNotifier.refreshNotifications(),
                  color: AppColors.pink,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (todayNotifs.isNotEmpty) ...[
                          _buildSectionHeader('Today'),
                          ...todayNotifs.map((notif) => NotificationTile(
                                notification: notif,
                                onTap: () {
                                  notificationNotifier.markAsRead(notif.notificationId);
                                },
                                onToggleFollow: () {
                                  notificationNotifier.toggleFollowActor(notif.actorId);
                                },
                              )),
                        ],
                        if (yesterdayNotifs.isNotEmpty) ...[
                          _buildSectionHeader('Yesterday'),
                          ...yesterdayNotifs.map((notif) => NotificationTile(
                                notification: notif,
                                onTap: () {
                                  notificationNotifier.markAsRead(notif.notificationId);
                                },
                                onToggleFollow: () {
                                  notificationNotifier.toggleFollowActor(notif.actorId);
                                },
                              )),
                        ],
                        if (earlierNotifs.isNotEmpty) ...[
                          _buildSectionHeader('Earlier'),
                          ...earlierNotifs.map((notif) => NotificationTile(
                                notification: notif,
                                onTap: () {
                                  notificationNotifier.markAsRead(notif.notificationId);
                                },
                                onToggleFollow: () {
                                  notificationNotifier.toggleFollowActor(notif.actorId);
                                },
                              )),
                        ],
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: AppColors.primaryText,
        ),
      ),
    );
  }
}
