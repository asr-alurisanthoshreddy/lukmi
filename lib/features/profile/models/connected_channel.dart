enum ConnectedChannelType {
  instagram,
  linkedin,
  facebook,
  snapchat,
  twitter,
  youtube,
  tiktok,
  github,
  custom,
}

extension ConnectedChannelTypeExtension on ConnectedChannelType {
  String get displayName {
    switch (this) {
      case ConnectedChannelType.instagram:
        return 'Instagram';
      case ConnectedChannelType.linkedin:
        return 'LinkedIn';
      case ConnectedChannelType.facebook:
        return 'Facebook';
      case ConnectedChannelType.snapchat:
        return 'Snapchat';
      case ConnectedChannelType.twitter:
        return 'Twitter';
      case ConnectedChannelType.youtube:
        return 'YouTube';
      case ConnectedChannelType.tiktok:
        return 'TikTok';
      case ConnectedChannelType.github:
        return 'GitHub';
      case ConnectedChannelType.custom:
        return 'Custom Link';
    }
  }

  String get defaultBaseUrl {
    switch (this) {
      case ConnectedChannelType.instagram:
        return 'https://instagram.com/';
      case ConnectedChannelType.linkedin:
        return 'https://linkedin.com/in/';
      case ConnectedChannelType.facebook:
        return 'https://facebook.com/';
      case ConnectedChannelType.snapchat:
        return 'https://snapchat.com/add/';
      case ConnectedChannelType.twitter:
        return 'https://x.com/';
      case ConnectedChannelType.youtube:
        return 'https://youtube.com/@';
      case ConnectedChannelType.tiktok:
        return 'https://tiktok.com/@';
      case ConnectedChannelType.github:
        return 'https://github.com/';
      case ConnectedChannelType.custom:
        return 'https://';
    }
  }
}

class ConnectedChannel {
  final String id;
  final ConnectedChannelType channelType;
  final String displayName;
  final String username;
  final String profileUrl;
  final bool isConnected;
  final bool isVerified;

  const ConnectedChannel({
    required this.id,
    required this.channelType,
    required this.displayName,
    required this.username,
    required this.profileUrl,
    this.isConnected = true,
    this.isVerified = false,
  });

  factory ConnectedChannel.fromJson(Map<String, dynamic> json) {
    final typeStr = json['channel_type'] as String? ?? 'custom';
    final type = ConnectedChannelType.values.firstWhere(
      (e) => e.name == typeStr,
      orElse: () => ConnectedChannelType.custom,
    );

    return ConnectedChannel(
      id: json['id'] ?? '',
      channelType: type,
      displayName: json['display_name'] ?? type.displayName,
      username: json['username'] ?? '',
      profileUrl: json['profile_url'] ?? '',
      isConnected: json['is_connected'] ?? true,
      isVerified: json['is_verified'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'channel_type': channelType.name,
      'display_name': displayName,
      'username': username,
      'profile_url': profileUrl,
      'is_connected': isConnected,
      'is_verified': isVerified,
    };
  }

  ConnectedChannel copyWith({
    String? id,
    ConnectedChannelType? channelType,
    String? displayName,
    String? username,
    String? profileUrl,
    bool? isConnected,
    bool? isVerified,
  }) {
    return ConnectedChannel(
      id: id ?? this.id,
      channelType: channelType ?? this.channelType,
      displayName: displayName ?? this.displayName,
      username: username ?? this.username,
      profileUrl: profileUrl ?? this.profileUrl,
      isConnected: isConnected ?? this.isConnected,
      isVerified: isVerified ?? this.isVerified,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ConnectedChannel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
