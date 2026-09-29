import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../models/home_feed_item.dart';

class FeedPostCard extends StatelessWidget {
  final HomeFeedItem item;
  final Function(String) onLikeToggle;
  final Function(String) onJoinEvent;

  const FeedPostCard({
    super.key,
    required this.item,
    required this.onLikeToggle,
    required this.onJoinEvent,
  });

  @override
  Widget build(BuildContext context) {
    final isEvent = item.type == FeedItemType.eventPost;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      decoration: const BoxDecoration(
        color: AppColors.surface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ==========================================================
          // AUTHOR HEADER ROW
          // ==========================================================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
            child: Row(
              children: [
                CircleBorderAvatar(url: item.authorAvatarUrl),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.authorName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        item.timestamp,
                        style: const TextStyle(
                          color: AppColors.mutedText,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_vert, color: AppColors.mutedText, size: 20),
                  onPressed: () {},
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
          
          // ==========================================================
          // EVENT CARD OVERLAY (IF EVENT POST)
          // ==========================================================
          if (isEvent && item.eventTitle != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 6.0),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.pink.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today, color: AppColors.pink, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.eventTitle!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${item.eventLocation} • ${item.eventTime}',
                            style: const TextStyle(
                              color: AppColors.mutedText,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: item.isJoined ? null : () => onJoinEvent(item.id),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: item.isJoined ? Colors.transparent : AppColors.pink,
                        foregroundColor: Colors.white,
                        side: item.isJoined
                            ? const BorderSide(color: AppColors.success)
                            : BorderSide.none,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      child: Text(item.isJoined ? 'Joined ✓' : 'Join Event'),
                    ),
                  ],
                ),
              ),
            ),

          // ==========================================================
          // RESPONSIVE 4:5 PORTRAIT POST MEDIA
          // ==========================================================
          if (item.mediaUrl != null)
            AspectRatio(
              aspectRatio: 4 / 5,
              child: CachedNetworkImage(
                imageUrl: item.mediaUrl!,
                fit: BoxFit.cover,
                width: double.infinity,
                placeholder: (context, url) => Container(color: AppColors.surface),
                errorWidget: (context, url, error) => const Center(
                  child: Icon(Icons.error_outline, color: AppColors.mutedText),
                ),
              ),
            ),

          // ==========================================================
          // ACTION ROW
          // ==========================================================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(
                    item.isLiked ? Icons.favorite : Icons.favorite_border,
                    color: item.isLiked ? AppColors.pink : Colors.white,
                    size: 24,
                  ),
                  onPressed: () => onLikeToggle(item.id),
                ),
                IconButton(
                  icon: const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 22),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.send_outlined, color: Colors.white, size: 22),
                  onPressed: () {},
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.bookmark_border, color: Colors.white, size: 24),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          // ==========================================================
          // LIKES, CAPTION, HASHTAGS & COMMENTS
          // ==========================================================
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${item.likesCount} likes',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                if (item.caption != null)
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 13, color: Colors.white70, height: 1.3),
                      children: [
                        TextSpan(
                          text: '${item.authorName} ',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        TextSpan(text: item.caption),
                      ],
                    ),
                  ),
                if (item.hashtags != null && item.hashtags!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    item.hashtags!.join(' '),
                    style: const TextStyle(
                      color: AppColors.purple,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                const SizedBox(height: 6),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    'View all ${item.commentsCount} comments',
                    style: const TextStyle(color: AppColors.mutedText, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CircleBorderAvatar extends StatelessWidget {
  final String url;
  const CircleBorderAvatar({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 18,
      backgroundColor: AppColors.surface,
      backgroundImage: CachedNetworkImageProvider(url),
    );
  }
}
