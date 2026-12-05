import 'package:lukmi/features/home/models/home_feed_item.dart';
import '../../models/activity_comment.dart';

class ActivityMockData {
  static List<HomeFeedItem> getMockLikedPosts() {
    return List.generate(6, (index) {
      return HomeFeedItem(
        id: 'liked_post_$index',
        type: FeedItemType.publicPost,
        authorName: 'Creator ${index + 1}',
        authorAvatarUrl:
            'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=150&q=80',
        timestamp: '${index + 1}d ago',
        caption: 'Incredible sunset capture from our latest expedition #${index + 1}',
        hashtags: const ['#Photography', '#Explorer', '#Lukmi'],
        mediaUrl: [
          'https://images.unsplash.com/photo-1501854140801-50d01698950b?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=600&q=80',
        ][index],
        likesCount: 154 + index * 22,
        commentsCount: 28 + index * 5,
        isLiked: true,
      );
    });
  }

  static List<ActivityComment> getMockComments() {
    return List.generate(5, (index) {
      return ActivityComment(
        id: 'comment_$index',
        postId: 'post_$index',
        postMediaUrl: [
          'https://images.unsplash.com/photo-1501854140801-50d01698950b?auto=format&fit=crop&w=400&q=80',
          'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=400&q=80',
          'https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=400&q=80',
          'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=400&q=80',
          'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=400&q=80',
        ][index],
        postAuthorName: 'Aria Sharma',
        commentText: 'This is such an inspiring perspective! Love the tones and composition here. 🔥 #${index + 1}',
        createdAt: DateTime.now().subtract(Duration(hours: index * 6 + 2)),
      );
    });
  }

  static List<HomeFeedItem> getMockSavedPosts() {
    return List.generate(4, (index) {
      return HomeFeedItem(
        id: 'saved_post_$index',
        type: FeedItemType.communityPost,
        authorName: 'Studio ${index + 1}',
        authorAvatarUrl:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=150&q=80',
        timestamp: '${index + 2}d ago',
        caption: 'Mastering natural lighting in urban environments tutorial series.',
        hashtags: const ['#Design', '#Tutorial', '#Lukmi'],
        mediaUrl: [
          'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=600&q=80',
        ][index],
        likesCount: 312 + index * 45,
        commentsCount: 42 + index * 7,
        isLiked: false,
      );
    });
  }

  static List<HomeFeedItem> getMockArchivedPosts() {
    return List.generate(3, (index) {
      return HomeFeedItem(
        id: 'archived_post_$index',
        type: FeedItemType.publicPost,
        authorName: 'Alex Morgan',
        authorAvatarUrl:
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=150&q=80',
        timestamp: 'Archived ${index + 1}w ago',
        caption: 'Memories from the autumn gallery exhibition 🍂🎨',
        hashtags: const ['#Archive', '#Exhibition'],
        mediaUrl: [
          'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=600&q=80',
          'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=600&q=80',
        ][index],
        likesCount: 85 + index * 10,
        commentsCount: 11,
        isLiked: false,
      );
    });
  }
}
