import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/notifications/models/app_notification.dart';

class NotificationTile extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback onTap;
  final VoidCallback? onToggleFollow;

  const NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
    this.onToggleFollow,
  });

  String _formatTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final diff = now.difference(dateTime);

    if (diff.inMinutes < 1) return 'now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    if (diff.inDays < 7) return '${diff.inDays}d';
    return '${diff.inDays ~/ 7}w';
  }

  @override
  Widget build(BuildContext context) {
    final isUnread = !notification.isRead;
    final isFollowType = notification.type == NotificationType.follow &&
        notification.isFollowingActor != null;

    return InkWell(
      onTap: onTap,
      child: Container(
        color: isUnread ? Colors.white.withValues(alpha: 0.04) : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ==========================================================
            // ACTOR AVATAR
            // ==========================================================
            CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.surface,
              backgroundImage: CachedNetworkImageProvider(notification.actorAvatarUrl),
            ),

            const SizedBox(width: 12),

            // ==========================================================
            // NOTIFICATION CONTENT TEXT & TIMESTAMP
            // ==========================================================
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(
                      style: const TextStyle(fontSize: 13.5, height: 1.35),
                      children: [
                        TextSpan(
                          text: '${notification.actorName} ',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryText,
                          ),
                        ),
                        TextSpan(
                          text: '${notification.message} ',
                          style: TextStyle(
                            color: isUnread ? Colors.white : Colors.white70,
                          ),
                        ),
                        TextSpan(
                          text: _formatTimeAgo(notification.createdAt),
                          style: const TextStyle(
                            color: AppColors.mutedText,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            // ==========================================================
            // TRAILING ITEM (POST THUMBNAIL OR FOLLOW BUTTON)
            // ==========================================================
            if (notification.postThumbnailUrl != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: notification.postThumbnailUrl!,
                  width: 42,
                  height: 42,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(color: AppColors.surface),
                  errorWidget: (context, url, error) => Container(color: AppColors.surface),
                ),
              )
            else if (isFollowType)
              SizedBox(
                height: 32,
                child: ElevatedButton(
                  onPressed: onToggleFollow,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: notification.isFollowingActor!
                        ? AppColors.surface
                        : AppColors.pink,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: notification.isFollowingActor!
                          ? BorderSide(color: Colors.white.withValues(alpha: 0.2))
                          : BorderSide.none,
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    notification.isFollowingActor! ? 'Following' : 'Follow',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
              )
            else if (isUnread)
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.pink,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
