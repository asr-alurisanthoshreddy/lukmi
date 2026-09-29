class DiscoveryProfile {
  final String id;
  final String name;
  final int age;
  final String avatarUrl;
  final String profileImageUrl;
  final String location;
  final double distance;
  final int matchPercentage;
  final List<String> interests;
  final String bio;
  final bool isFollowing;

  const DiscoveryProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.avatarUrl,
    required this.profileImageUrl,
    required this.location,
    required this.distance,
    required this.matchPercentage,
    required this.interests,
    required this.bio,
    this.isFollowing = false,
  });

  DiscoveryProfile copyWith({bool? isFollowing}) {
    return DiscoveryProfile(
      id: id,
      name: name,
      age: age,
      avatarUrl: avatarUrl,
      profileImageUrl: profileImageUrl,
      location: location,
      distance: distance,
      matchPercentage: matchPercentage,
      interests: interests,
      bio: bio,
      isFollowing: isFollowing ?? this.isFollowing,
    );
  }
}
