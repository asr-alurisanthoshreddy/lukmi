enum NotificationType {
  like,
  comment,
  follow,
  newPost,
  mention,
  event,
  system,
}

class AppNotification {
  final String notificationId;
  final NotificationType type;
  final String actorId;
  final String actorName;
  final String actorAvatarUrl;
  final String? postId;
  final String? postThumbnailUrl;
  final String? commentId;
  final String message;
  final DateTime createdAt;
  final bool isRead;
  final bool? isFollowingActor;

  const AppNotification({
    required this.notificationId,
    required this.type,
    required this.actorId,
    required this.actorName,
    required this.actorAvatarUrl,
    this.postId,
    this.postThumbnailUrl,
    this.commentId,
    required this.message,
    required this.createdAt,
    this.isRead = false,
    this.isFollowingActor,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      notificationId: json['notification_id'] ?? json['id'] ?? '',
      type: NotificationType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => NotificationType.system,
      ),
      actorId: json['actor_id'] ?? '',
      actorName: json['actor_name'] ?? '',
      actorAvatarUrl: json['actor_avatar_url'] ?? '',
      postId: json['post_id'],
      postThumbnailUrl: json['post_thumbnail_url'],
      commentId: json['comment_id'],
      message: json['message'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      isRead: json['is_read'] ?? false,
      isFollowingActor: json['is_following_actor'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'notification_id': notificationId,
      'type': type.name,
      'actor_id': actorId,
      'actor_name': actorName,
      'actor_avatar_url': actorAvatarUrl,
      'post_id': postId,
      'post_thumbnail_url': postThumbnailUrl,
      'comment_id': commentId,
      'message': message,
      'created_at': createdAt.toIso8601String(),
      'is_read': isRead,
      'is_following_actor': isFollowingActor,
    };
  }

  AppNotification copyWith({
    String? notificationId,
    NotificationType? type,
    String? actorId,
    String? actorName,
    String? actorAvatarUrl,
    String? postId,
    String? postThumbnailUrl,
    String? commentId,
    String? message,
    DateTime? createdAt,
    bool? isRead,
    bool? isFollowingActor,
  }) {
    return AppNotification(
      notificationId: notificationId ?? this.notificationId,
      type: type ?? this.type,
      actorId: actorId ?? this.actorId,
      actorName: actorName ?? this.actorName,
      actorAvatarUrl: actorAvatarUrl ?? this.actorAvatarUrl,
      postId: postId ?? this.postId,
      postThumbnailUrl: postThumbnailUrl ?? this.postThumbnailUrl,
      commentId: commentId ?? this.commentId,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
      isFollowingActor: isFollowingActor ?? this.isFollowingActor,
    );
  }
}
