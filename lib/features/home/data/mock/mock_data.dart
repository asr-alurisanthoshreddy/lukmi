import '../../../stories/models/story_item.dart';
import '../../../stories/models/story_preview.dart';
import '../../../discovery/models/discovery_profile.dart';
import '../../../profile/models/user_profile.dart';
import '../../models/home_feed_item.dart';

class MockData {
  // ================================================================
  // MOCK USER PROFILE
  // ================================================================

  static UserProfile getMockUserProfile() {
    return const UserProfile(
      id: 'current_user_1',
      name: 'Alex Morgan',
      username: 'alex_morgan',
      avatarUrl:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=300&q=80',
      bio:
          'Digital Creator & Visual Artist 🎨✨ | Exploring new horizons with Lukmi',
      postsCount: 42,
      followersCount: 1280,
      followingCount: 384,
      postMediaUrls: [
        'https://images.unsplash.com/photo-1501854140801-50d01698950b?auto=format&fit=crop&w=400&q=80',
        'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=400&q=80',
        'https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=400&q=80',
        'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=400&q=80',
        'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=400&q=80',
        'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=400&q=80',
        'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=400&q=80',
        'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=400&q=80',
        'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=400&q=80',
      ],
    );
  }

  // ================================================================
  // MOCK STORIES
  // ================================================================

  static List<StoryPreview> getMockStories() {
    final storyImages = [
      'https://images.unsplash.com/photo-1501854140801-50d01698950b?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1500534623283-312aade485b7?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=1200&q=80',
      'https://images.unsplash.com/photo-1472214103451-9374bd1c798e?auto=format&fit=crop&w=1200&q=80',
    ];

    final avatarImages = [
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=150&q=80',
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=150&q=80',
      'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=150&q=80',
      'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=150&q=80',
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=150&q=80',
      'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=150&q=80',
      'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=150&q=80',
      'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?auto=format&fit=crop&w=150&q=80',
      'https://images.unsplash.com/photo-1521119989659-a83eee488004?auto=format&fit=crop&w=150&q=80',
      'https://images.unsplash.com/photo-1529626455594-4ff0802cfb7e?auto=format&fit=crop&w=150&q=80',
    ];

    return List.generate(
      10,
      (index) {
        final userId = 'user_$index';
        final itemCount = (index % 2) + 2;

        final items = List.generate(itemCount, (itemIdx) {
          final imgIdx = (index + itemIdx) % storyImages.length;
          final isSeen = (index == 3 || index == 5);
          return StoryItem(
            id: '${userId}_story_$itemIdx',
            mediaUrl: storyImages[imgIdx],
            createdAt: DateTime.now().subtract(Duration(hours: index + itemIdx + 1)),
            isSeen: isSeen,
          );
        });

        return StoryPreview(
          userId: userId,
          userName: index == 0 ? 'Your story' : 'User $index',
          avatarUrl: avatarImages[index],
          items: items,
          createdAt: DateTime.now().subtract(Duration(hours: index + 1)),
        );
      },
    );
  }

  // ================================================================
  // MOCK DISCOVERY PROFILES
  // ================================================================

  static List<DiscoveryProfile> getMockDiscoveryProfiles() {
    final names = [
      'Aria',
      'Ethan',
      'Zoe',
      'Finn',
      'Nour',
      'Ryan',
      'Maya',
      'Liam',
      'Chloe',
      'Lucas',
      'Amara',
      'Kai'
    ];
    final categories = ['Music', 'Gaming', 'Art', 'Travel', 'Sports', 'Tech'];
    final profileImages = [
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=600&q=80',
      'https://images.unsplash.com/photo-1521119989659-a83eee488004?auto=format&fit=crop&w=600&q=80',
    ];

    return List.generate(
      12,
      (index) {
        final name = names[index % names.length];
        final primaryCategory = categories[index % categories.length];
        final secondaryCategory = categories[(index + 2) % categories.length];

        return DiscoveryProfile(
          id: 'discovery_$index',
          name: name,
          age: 21 + (index % 10),
          avatarUrl: profileImages[index % profileImages.length],
          profileImageUrl: profileImages[index % profileImages.length],
          location: 'City ${index + 1}',
          distance: 1.2 + (index * 0.8),
          matchPercentage: 75 + ((index * 7) % 24),
          interests: [primaryCategory, secondaryCategory, 'Photography'],
          bio:
              'Creative soul passionate about $primaryCategory, $secondaryCategory, and good conversations.',
          isFollowing: false,
        );
      },
    );
  }

  // ================================================================
  // MOCK FEED ITEMS
  // ================================================================

  static List<HomeFeedItem> getMockFeedItems() {
    final types = FeedItemType.values;

    return List.generate(
      20,
      (index) {
        final type = types[index % types.length];

        return HomeFeedItem(
          id: 'feed_$index',
          type: type,
          authorName: 'Author $index',
          authorAvatarUrl:
              'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=150&q=80',
          timestamp: '${index + 1}m ago',
          caption:
              'This is an optimal, decoupled production-grade post sample with index $index.',
          hashtags: [
            '#Discovery',
            '#Lukmi',
            '#Social',
          ],
          mediaUrl:
              'https://images.unsplash.com/photo-1501854140801-50d01698950b?auto=format&fit=crop&w=800&q=80',
          likesCount: 10 + index * 5,
          commentsCount: 2 + index,
          isLiked: false,
          eventTitle:
              type == FeedItemType.eventPost
                  ? 'Social Mixer Event $index'
                  : null,
          eventLocation:
              type == FeedItemType.eventPost
                  ? 'Main Lounge Hub'
                  : null,
          eventTime:
              type == FeedItemType.eventPost
                  ? '7:00 PM'
                  : null,
          isJoined: false,
        );
      },
    );
  }
}
