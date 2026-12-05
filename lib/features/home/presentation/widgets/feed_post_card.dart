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

  void _showCommentsBottomSheet(BuildContext context, HomeFeedItem item) {
    final TextEditingController commentController = TextEditingController();
    List<Map<String, String>> localComments = [
      {
        'name': 'Zoe Miller',
        'avatar': 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=150&q=80',
        'text': 'This is stunning! 😍',
        'time': '2h ago'
      },
      {
        'name': 'Ethan Vance',
        'avatar': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=150&q=80',
        'text': 'Amazing composition and lighting!',
        'time': '4h ago'
      },
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateModal) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Container(
                height: MediaQuery.of(context).size.height * 0.6,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  children: [
                    // Drag handle
                    Container(
                      width: 36,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const Text(
                      'Comments',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Divider(color: Colors.white10, height: 20),
                    Expanded(
                      child: localComments.isEmpty
                          ? const Center(
                              child: Text(
                                'No comments yet. Be the first to comment!',
                                style: TextStyle(color: AppColors.mutedText),
                              ),
                            )
                          : ListView.separated(
                              itemCount: localComments.length,
                              separatorBuilder: (context, index) =>
                                  const SizedBox(height: 16),
                              itemBuilder: (context, index) {
                                final c = localComments[index];
                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      radius: 16,
                                      backgroundImage:
                                          CachedNetworkImageProvider(c['avatar']!),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          RichText(
                                            text: TextSpan(
                                              style: const TextStyle(fontSize: 13, color: Colors.white),
                                              children: [
                                                TextSpan(
                                                  text: '${c['name']} ',
                                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                                ),
                                                TextSpan(
                                                  text: c['text'],
                                                  style: const TextStyle(color: Colors.white70),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            c['time']!,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              color: AppColors.mutedText,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(Icons.favorite_border, size: 14, color: AppColors.mutedText),
                                  ],
                                );
                              },
                            ),
                    ),
                    const Divider(color: Colors.white10, height: 16),
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 16,
                          backgroundColor: AppColors.background,
                          child: Icon(Icons.person, size: 18, color: AppColors.mutedText),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            controller: commentController,
                            style: const TextStyle(color: Colors.white, fontSize: 13),
                            decoration: const InputDecoration(
                              hintText: 'Add a comment...',
                              hintStyle: TextStyle(color: AppColors.mutedText, fontSize: 13),
                              border: InputBorder.none,
                              isDense: true,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            if (commentController.text.trim().isNotEmpty) {
                              setStateModal(() {
                                localComments.add({
                                  'name': 'Alex Morgan',
                                  'avatar': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=150&q=80',
                                  'text': commentController.text.trim(),
                                  'time': 'Just now',
                                });
                                commentController.clear();
                              });
                            }
                          },
                          child: const Text(
                            'Post',
                            style: TextStyle(
                              color: AppColors.pink,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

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
          // ACTION ROW WITH SIDE-BY-SIDE COUNTS (LIKES, COMMENTS, SHARES)
          // ==========================================================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
            child: Row(
              children: [
                // Likes with count
                InkWell(
                  onTap: () => onLikeToggle(item.id),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                    child: Row(
                      children: [
                        Icon(
                          item.isLiked ? Icons.favorite : Icons.favorite_border,
                          color: item.isLiked ? AppColors.pink : Colors.white,
                          size: 24,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${item.likesCount}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 4),

                // Comments with count (taps to open Instagram-style comments sheet)
                InkWell(
                  onTap: () => _showCommentsBottomSheet(context, item),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.chat_bubble_outline,
                          color: Colors.white,
                          size: 22,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${item.commentsCount}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 4),

                // Share / Send with count
                InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                    child: Row(
                      children: const [
                        Icon(
                          Icons.send_outlined,
                          color: Colors.white,
                          size: 22,
                        ),
                        SizedBox(width: 6),
                        Text(
                          '3',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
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
          // CAPTION & HASHTAGS (WITHOUT "VIEW ALL COMMENTS")
          // ==========================================================
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
    selfWidget() {
      return CircleAvatar(
        radius: 18,
        backgroundColor: AppColors.surface,
        backgroundImage: CachedNetworkImageProvider(url),
      );
    }
    return selfWidget();
  }
}
