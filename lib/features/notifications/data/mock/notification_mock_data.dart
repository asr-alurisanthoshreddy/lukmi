import 'package:lukmi/features/notifications/models/app_notification.dart';

class NotificationMockData {
  static List<AppNotification> getMockNotifications() {
    final now = DateTime.now();

    return [
      AppNotification(
        notificationId: 'notif_1',
        type: NotificationType.like,
        actorId: 'user_1',
        actorName: 'Rahul Sharma',
        actorAvatarUrl:
            'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=150&q=80',
        postId: 'post_101',
        postThumbnailUrl:
            'https://images.unsplash.com/photo-1501854140801-50d01698950b?auto=format&fit=crop&w=150&q=80',
        message: 'liked your post.',
        createdAt: now.subtract(const Duration(minutes: 2)),
        isRead: false,
      ),
      AppNotification(
        notificationId: 'notif_2',
        type: NotificationType.comment,
        actorId: 'user_2',
        actorName: 'Priya Patel',
        actorAvatarUrl:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=150&q=80',
        postId: 'post_101',
        postThumbnailUrl:
            'https://images.unsplash.com/photo-1501854140801-50d01698950b?auto=format&fit=crop&w=150&q=80',
        commentId: 'comment_1',
        message: 'commented: "Incredible shot! Love the colors! 😍"',
        createdAt: now.subtract(const Duration(minutes: 15)),
        isRead: false,
      ),
      AppNotification(
        notificationId: 'notif_3',
        type: NotificationType.follow,
        actorId: 'user_3',
        actorName: 'Arjun Verma',
        actorAvatarUrl:
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=150&q=80',
        message: 'started following you.',
        createdAt: now.subtract(const Duration(minutes: 45)),
        isRead: false,
        isFollowingActor: false,
      ),
      AppNotification(
        notificationId: 'notif_4',
        type: NotificationType.mention,
        actorId: 'user_4',
        actorName: 'Meena Kapoor',
        actorAvatarUrl:
            'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=150&q=80',
        postId: 'post_102',
        postThumbnailUrl:
            'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=150&q=80',
        message: 'mentioned you in a comment: "@alex_morgan check this out!"',
        createdAt: now.subtract(const Duration(hours: 2)),
        isRead: true,
      ),
      AppNotification(
        notificationId: 'notif_5',
        type: NotificationType.event,
        actorId: 'user_5',
        actorName: 'Lukmi Events',
        actorAvatarUrl:
            'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=150&q=80',
        message: 'invited you to the "Social Mixer & Creator Lounge" event.',
        createdAt: now.subtract(const Duration(hours: 4)),
        isRead: true,
      ),
      AppNotification(
        notificationId: 'notif_6',
        type: NotificationType.newPost,
        actorId: 'user_6',
        actorName: 'Sophia Chen',
        actorAvatarUrl:
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=150&q=80',
        postId: 'post_103',
        postThumbnailUrl:
            'https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=150&q=80',
        message: 'posted something new for the first time in a while.',
        createdAt: now.subtract(const Duration(hours: 6)),
        isRead: true,
      ),
      AppNotification(
        notificationId: 'notif_7',
        type: NotificationType.like,
        actorId: 'user_7',
        actorName: 'Aarav Nair',
        actorAvatarUrl:
            'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=150&q=80',
        postId: 'post_104',
        postThumbnailUrl:
            'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=150&q=80',
        message: 'liked your post.',
        createdAt: now.subtract(const Duration(days: 1)),
        isRead: true,
      ),
      AppNotification(
        notificationId: 'notif_8',
        type: NotificationType.follow,
        actorId: 'user_8',
        actorName: 'Emma Watson',
        actorAvatarUrl:
            'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?auto=format&fit=crop&w=150&q=80',
        message: 'started following you.',
        createdAt: now.subtract(const Duration(days: 1)),
        isRead: true,
        isFollowingActor: true,
      ),
      AppNotification(
        notificationId: 'notif_9',
        type: NotificationType.system,
        actorId: 'system',
        actorName: 'Lukmi Team',
        actorAvatarUrl:
            'https://images.unsplash.com/photo-1521119989659-a83eee488004?auto=format&fit=crop&w=150&q=80',
        message: 'Welcome to Lukmi! Complete your profile to discover creators near you.',
        createdAt: now.subtract(const Duration(days: 2)),
        isRead: true,
      ),
      AppNotification(
        notificationId: 'notif_10',
        type: NotificationType.comment,
        actorId: 'user_9',
        actorName: 'David Miller',
        actorAvatarUrl:
            'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?auto=format&fit=crop&w=150&q=80',
        postId: 'post_104',
        postThumbnailUrl:
            'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=150&q=80',
        commentId: 'comment_2',
        message: 'commented: "Where was this taken? The lighting is amazing!"',
        createdAt: now.subtract(const Duration(days: 3)),
        isRead: true,
      ),
    ];
  }
}
