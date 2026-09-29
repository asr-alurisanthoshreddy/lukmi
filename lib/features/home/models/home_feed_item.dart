enum FeedItemType { connectionPost, publicPost, communityPost, eventPost }

class HomeFeedItem {
  final String id;
  final FeedItemType type;
  final String authorName;
  final String authorAvatarUrl;
  final String timestamp;
  final String? caption;
  final List<String>? hashtags;
  final String? mediaUrl;
  final int likesCount;
  final int commentsCount;
  final bool isLiked;
  
  final String? eventTitle;
  final String? eventLocation;
  final String? eventTime;
  final bool isJoined;

  const HomeFeedItem({
    required this.id,
    required this.type,
    required this.authorName,
    required this.authorAvatarUrl,
    required this.timestamp,
    this.caption,
    this.hashtags,
    this.mediaUrl,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.isLiked = false,
    this.eventTitle,
    this.eventLocation,
    this.eventTime,
    this.isJoined = false,
  });

  HomeFeedItem copyWith({bool? isLiked, int? likesCount, bool? isJoined}) {
    return HomeFeedItem(
      id: id,
      type: type,
      authorName: authorName,
      authorAvatarUrl: authorAvatarUrl,
      timestamp: timestamp,
      caption: caption,
      hashtags: hashtags,
      mediaUrl: mediaUrl,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount,
      isLiked: isLiked ?? this.isLiked,
      eventTitle: eventTitle,
      eventLocation: eventLocation,
      eventTime: eventTime,
      isJoined: isJoined ?? this.isJoined,
    );
  }
}
