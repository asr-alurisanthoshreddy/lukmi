import 'package:lukmi/features/home/models/home_feed_item.dart';
import 'connected_channel.dart';
import 'interest.dart';

class UserProfile {
  final String id;
  final String name;
  final String username;
  final String avatarUrl;
  final String bio;
  final int postsCount;
  final int followersCount;
  final int followingCount;
  final List<Interest> interests;
  final List<ConnectedChannel> connectedChannels;
  final List<String> postMediaUrls;
  final List<String> taggedPostMediaUrls;
  final List<String> mentionedPostMediaUrls;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const UserProfile({
    required this.id,
    required this.name,
    required this.username,
    required this.avatarUrl,
    required this.bio,
    this.postsCount = 0,
    this.followersCount = 0,
    this.followingCount = 0,
    this.interests = const [],
    this.connectedChannels = const [],
    this.postMediaUrls = const [],
    this.taggedPostMediaUrls = const [],
    this.mentionedPostMediaUrls = const [],
    this.createdAt,
    this.updatedAt,
  });

  /// Map postMediaUrls to rich HomeFeedItems for grid-to-feed presentation
  List<HomeFeedItem> get posts {
    return List.generate(postMediaUrls.length, (index) {
      return HomeFeedItem(
        id: '${id}_post_$index',
        type: FeedItemType.publicPost,
        authorName: name,
        authorAvatarUrl: avatarUrl,
        timestamp: '${(index + 1) * 2}h ago',
        caption: 'Creating and sharing moments on Lukmi #visuals #creator',
        hashtags: const ['#Lukmi', '#Creator', '#Art'],
        mediaUrl: postMediaUrls[index],
        likesCount: 42 + index * 12,
        commentsCount: 8 + index * 2,
        isLiked: index % 2 == 0,
      );
    });
  }

  /// Map taggedPostMediaUrls to rich HomeFeedItems for Tags tab
  List<HomeFeedItem> get taggedPosts {
    return List.generate(taggedPostMediaUrls.length, (index) {
      return HomeFeedItem(
        id: '${id}_tagged_$index',
        type: FeedItemType.communityPost,
        authorName: 'Collaborator ${index + 1}',
        authorAvatarUrl:
            'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=150&q=80',
        timestamp: '${index + 1}d ago',
        caption: 'Great creative session with @$username! Check out this collaboration 📸',
        hashtags: const ['#Collaboration', '#LukmiCommunity'],
        mediaUrl: taggedPostMediaUrls[index],
        likesCount: 64 + index * 15,
        commentsCount: 14 + index * 3,
        isLiked: false,
      );
    });
  }

  /// Map mentionedPostMediaUrls to rich HomeFeedItems for Mentions tab
  List<HomeFeedItem> get mentionedPosts {
    return List.generate(mentionedPostMediaUrls.length, (index) {
      return HomeFeedItem(
        id: '${id}_mentioned_$index',
        type: FeedItemType.publicPost,
        authorName: 'Creator ${index + 1}',
        authorAvatarUrl:
            'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=150&q=80',
        timestamp: '${index + 2}d ago',
        caption: 'Shoutout to @$username for the amazing creative direction! 🔥',
        hashtags: const ['#Inspiration', '#Lukmi'],
        mediaUrl: mentionedPostMediaUrls[index],
        likesCount: 92 + index * 20,
        commentsCount: 22 + index * 4,
        isLiked: true,
      );
    });
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      username: json['username'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      bio: json['bio'] ?? '',
      postsCount: json['posts_count'] ?? 0,
      followersCount: json['followers_count'] ?? 0,
      followingCount: json['following_count'] ?? 0,
      interests: (json['interests'] as List<dynamic>?)
              ?.map((e) => Interest.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      connectedChannels: (json['connected_channels'] as List<dynamic>?)
              ?.map((e) => ConnectedChannel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      postMediaUrls: json['post_media_urls'] != null
          ? List<String>.from(json['post_media_urls'])
          : const [],
      taggedPostMediaUrls: json['tagged_post_media_urls'] != null
          ? List<String>.from(json['tagged_post_media_urls'])
          : const [],
      mentionedPostMediaUrls: json['mentioned_post_media_urls'] != null
          ? List<String>.from(json['mentioned_post_media_urls'])
          : const [],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'username': username,
      'avatar_url': avatarUrl,
      'bio': bio,
      'posts_count': postsCount,
      'followers_count': followersCount,
      'following_count': followingCount,
      'interests': interests.map((e) => e.toJson()).toList(),
      'connected_channels': connectedChannels.map((e) => e.toJson()).toList(),
      'post_media_urls': postMediaUrls,
      'tagged_post_media_urls': taggedPostMediaUrls,
      'mentioned_post_media_urls': mentionedPostMediaUrls,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  UserProfile copyWith({
    String? id,
    String? name,
    String? username,
    String? avatarUrl,
    String? bio,
    int? postsCount,
    int? followersCount,
    int? followingCount,
    List<Interest>? interests,
    List<ConnectedChannel>? connectedChannels,
    List<String>? postMediaUrls,
    List<String>? taggedPostMediaUrls,
    List<String>? mentionedPostMediaUrls,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      bio: bio ?? this.bio,
      postsCount: postsCount ?? this.postsCount,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      interests: interests ?? this.interests,
      connectedChannels: connectedChannels ?? this.connectedChannels,
      postMediaUrls: postMediaUrls ?? this.postMediaUrls,
      taggedPostMediaUrls: taggedPostMediaUrls ?? this.taggedPostMediaUrls,
      mentionedPostMediaUrls:
          mentionedPostMediaUrls ?? this.mentionedPostMediaUrls,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
