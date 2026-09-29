class StoryItem {
  final String id;
  final String mediaUrl;
  final DateTime createdAt;
  final bool isSeen;

  const StoryItem({
    required this.id,
    required this.mediaUrl,
    required this.createdAt,
    this.isSeen = false,
  });

  factory StoryItem.fromJson(Map<String, dynamic> json) {
    return StoryItem(
      id: json['id'] ?? '',
      mediaUrl: json['media_url'] ?? '',
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : DateTime.now(),
      isSeen: json['is_seen'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'media_url': mediaUrl,
      'created_at': createdAt.toIso8601String(),
      'is_seen': isSeen,
    };
  }

  StoryItem copyWith({
    String? id,
    String? mediaUrl,
    DateTime? createdAt,
    bool? isSeen,
  }) {
    return StoryItem(
      id: id ?? this.id,
      mediaUrl: mediaUrl ?? this.mediaUrl,
      createdAt: createdAt ?? this.createdAt,
      isSeen: isSeen ?? this.isSeen,
    );
  }
}
