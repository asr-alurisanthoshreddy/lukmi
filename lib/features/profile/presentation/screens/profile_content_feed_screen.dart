import 'package:flutter/material.dart';
import 'package:lukmi/core/theme/app_colors.dart';
import 'package:lukmi/features/home/models/home_feed_item.dart';
import 'package:lukmi/features/home/presentation/widgets/feed_post_card.dart';

class ProfileContentFeedScreen extends StatefulWidget {
  final List<HomeFeedItem> posts;
  final int initialIndex;
  final String title;

  const ProfileContentFeedScreen({
    super.key,
    required this.posts,
    required this.initialIndex,
    this.title = 'Posts',
  });

  static Future<void> open(
    BuildContext context, {
    required List<HomeFeedItem> posts,
    required int initialIndex,
    required String title,
  }) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfileContentFeedScreen(
          posts: posts,
          initialIndex: initialIndex,
          title: title,
        ),
      ),
    );
  }

  @override
  State<ProfileContentFeedScreen> createState() =>
      _ProfileContentFeedScreenState();
}

class _ProfileContentFeedScreenState extends State<ProfileContentFeedScreen> {
  late List<HomeFeedItem> _feedPosts;
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _feedPosts = List.from(widget.posts);

    // Estimate card height for initial offset
    const double estimatedCardHeight = 560.0;
    final double initialOffset = widget.initialIndex * estimatedCardHeight;

    _scrollController = ScrollController(
      initialScrollOffset: initialOffset,
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _handleLikeToggle(String postId) {
    setState(() {
      _feedPosts = _feedPosts.map((post) {
        if (post.id == postId) {
          final newLiked = !post.isLiked;
          final newCount = newLiked ? post.likesCount + 1 : post.likesCount - 1;
          return post.copyWith(isLiked: newLiked, likesCount: newCount);
        }
        return post;
      }).toList();
    });
  }

  void _handleJoinEvent(String postId) {
    setState(() {
      _feedPosts = _feedPosts.map((post) {
        if (post.id == postId) {
          return post.copyWith(isJoined: true);
        }
        return post;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryText),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryText,
          ),
        ),
      ),
      body: _feedPosts.isEmpty
          ? const Center(
              child: Text(
                'No content available',
                style: TextStyle(color: AppColors.mutedText),
              ),
            )
          : ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.only(bottom: 40),
              itemCount: _feedPosts.length,
              itemBuilder: (context, index) {
                final item = _feedPosts[index];
                return FeedPostCard(
                  item: item,
                  onLikeToggle: (id) => _handleLikeToggle(id),
                  onJoinEvent: (id) => _handleJoinEvent(id),
                );
              },
            ),
    );
  }
}
