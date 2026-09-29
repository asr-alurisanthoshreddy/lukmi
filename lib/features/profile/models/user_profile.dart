// ignore_for_file: prefer_initializing_formals

class UserProfile {
  final String id;
  final String name;
  final String username;
  final String avatarUrl;
  final String bio;
  final int postsCount;
  final int followersCount;
  final int followingCount;
  final List<String>? _postMediaUrls;

  List<String> get postMediaUrls => _postMediaUrls ?? const [];

  const UserProfile({
    required this.id,
    required this.name,
    required this.username,
    required this.avatarUrl,
    required this.bio,
    this.postsCount = 0,
    this.followersCount = 0,
    this.followingCount = 0,
    List<String>? postMediaUrls,
  }) : _postMediaUrls = postMediaUrls;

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
      postMediaUrls: json['post_media_urls'] != null
          ? List<String>.from(json['post_media_urls'])
          : const [],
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
      'post_media_urls': postMediaUrls,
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
    List<String>? postMediaUrls,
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
      postMediaUrls: postMediaUrls ?? _postMediaUrls,
    );
  }
}
