import 'package:lukmi/features/notifications/data/mock/notification_mock_data.dart';
import 'package:lukmi/features/notifications/models/app_notification.dart';

abstract class NotificationRepository {
  Future<List<AppNotification>> getNotifications();
  Future<void> markAsRead(String notificationId);
  Future<void> markAllAsRead();
  Future<int> getUnreadCount();
  Future<bool> toggleFollowActor(String actorId);
}

class MockNotificationRepository implements NotificationRepository {
  late List<AppNotification> _notifications;

  MockNotificationRepository() {
    _notifications = List.from(NotificationMockData.getMockNotifications());
  }

  @override
  Future<List<AppNotification>> getNotifications() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _notifications.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return List.unmodifiable(_notifications);
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final index = _notifications.indexWhere((n) => n.notificationId == notificationId);
    if (index >= 0) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
    }
  }

  @override
  Future<void> markAllAsRead() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _notifications = _notifications.map((n) => n.copyWith(isRead: true)).toList();
  }

  @override
  Future<int> getUnreadCount() async {
    return _notifications.where((n) => !n.isRead).length;
  }

  @override
  Future<bool> toggleFollowActor(String actorId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _notifications = _notifications.map((n) {
      if (n.actorId == actorId && n.isFollowingActor != null) {
        return n.copyWith(isFollowingActor: !n.isFollowingActor!);
      }
      return n;
    }).toList();
    return true;
  }
}
