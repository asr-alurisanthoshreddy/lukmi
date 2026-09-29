class MapUser {
  final String userId;
  final String userName;
  final String avatarUrl;
  final double latitude;
  final double longitude;
  final int age;
  final String location;
  final double distance;
  final String bio;
  final DateTime locationUpdatedAt;

  const MapUser({
    required this.userId,
    required this.userName,
    required this.avatarUrl,
    required this.latitude,
    required this.longitude,
    required this.age,
    required this.location,
    required this.distance,
    required this.bio,
    required this.locationUpdatedAt,
  });

  factory MapUser.fromJson(Map<String, dynamic> json) {
    return MapUser(
      userId: json['user_id'] ?? json['id'] ?? '',
      userName: json['user_name'] ?? json['name'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      age: json['age'] ?? 20,
      location: json['location'] ?? '',
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      bio: json['bio'] ?? '',
      locationUpdatedAt: json['location_updated_at'] != null
          ? DateTime.parse(json['location_updated_at'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'user_name': userName,
      'avatar_url': avatarUrl,
      'latitude': latitude,
      'longitude': longitude,
      'age': age,
      'location': location,
      'distance': distance,
      'bio': bio,
      'location_updated_at': locationUpdatedAt.toIso8601String(),
    };
  }

  MapUser copyWith({
    String? userId,
    String? userName,
    String? avatarUrl,
    double? latitude,
    double? longitude,
    int? age,
    String? location,
    double? distance,
    String? bio,
    DateTime? locationUpdatedAt,
  }) {
    return MapUser(
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      age: age ?? this.age,
      location: location ?? this.location,
      distance: distance ?? this.distance,
      bio: bio ?? this.bio,
      locationUpdatedAt: locationUpdatedAt ?? this.locationUpdatedAt,
    );
  }
}
