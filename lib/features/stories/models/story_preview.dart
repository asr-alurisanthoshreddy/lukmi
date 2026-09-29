import 'story_item.dart';

class StoryPreview {
  final String userId;
  final String userName;
  final String avatarUrl;
  final List<StoryItem> items;
  final DateTime createdAt;

  const StoryPreview({
    required this.userId,
    required this.userName,
    required this.avatarUrl,
    required this.items,
    required this.createdAt,
  });

  bool get hasUnseenStory => items.any((item) => !item.isSeen);
  int get storyCount => items.length;
  String get storyImageUrl =>
      (firstUnseenItem ?? (items.isNotEmpty ? items.first : null))?.mediaUrl ?? '';

  StoryItem? get firstUnseenItem {
    for (final item in items) {
      if (!item.isSeen) return item;
    }
    return null;
  }

  int get firstUnseenIndex {
    final index = items.indexWhere((item) => !item.isSeen);
    return index >= 0 ? index : 0;
  }

  factory StoryPreview.fromJson(Map<String, dynamic> json) {
    final itemsList = (json['items'] as List?)
            ?.map((e) => StoryItem.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];

    return StoryPreview(
      userId: json['user_id'] ?? '',
      userName: json['user_name'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      items: itemsList,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'user_name': userName,
      'avatar_url': avatarUrl,
      'items': items.map((e) => e.toJson()).toList(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  StoryPreview copyWith({
    String? userId,
    String? userName,
    String? avatarUrl,
    List<StoryItem>? items,
    DateTime? createdAt,
  }) {
    return StoryPreview(
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      items: items ?? this.items,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
