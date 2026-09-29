import 'package:lukmi/features/map/models/map_user.dart';

class MapMockData {
  // Central mock location coordinates (San Francisco area)
  static const double centerLatitude = 37.7749;
  static const double centerLongitude = -122.4194;

  static List<MapUser> getMockMapUsers() {
    final now = DateTime.now();

    final avatars = [
      'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1531123897727-8f129e1688ce?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=300&q=80',
      'https://images.unsplash.com/photo-1521119989659-a83eee488004?auto=format&fit=crop&w=300&q=80',
    ];

    final names = [
      'Aria Sharma',
      'Ethan Vance',
      'Zoe Miller',
      'Finn O\'Connor',
      'Nour Ali',
      'Ryan Gosling',
      'Maya Lin',
      'Liam Payne',
      'Chloe Bennett',
      'Lucas Scott',
      'Amara King',
      'Kai Thorne',
    ];

    final bios = [
      'Visual Artist & Coffee Lover 🎨☕',
      'Tech Founder & Weekend Hiker 🏃‍♂️💻',
      'Music Producer & Vinyl Collector 🎵🎧',
      'Architect & Urban Explorer 🏙️✨',
      'Foodie & Travel Photographer 📸✈️',
      'Film Director & Writer 🎬📖',
      'UI/UX Designer & Yoga Instructor 🧘‍♀️🎨',
      'Software Engineer & Surfer 🌊⚡',
      'Fashion Stylist & Creative Director 👗✨',
      'Landscape Photographer & Adventurer 🏔️',
      'Poet & Digital Storyteller 📝✨',
      '3D Artist & Gamer 🎮🎨',
    ];

    final offsets = [
      [0.005, 0.003],
      [-0.008, 0.006],
      [0.012, -0.005],
      [-0.004, -0.010],
      [0.009, 0.011],
      [-0.011, -0.007],
      [0.003, -0.012],
      [-0.006, 0.008],
      [0.015, -0.002],
      [-0.014, 0.004],
      [0.007, -0.009],
      [-0.003, 0.014],
    ];

    return List.generate(12, (i) {
      final lat = centerLatitude + offsets[i][0];
      final lng = centerLongitude + offsets[i][1];
      final dist = 0.5 + (i * 0.4);

      return MapUser(
        userId: 'map_user_${i + 1}',
        userName: names[i],
        avatarUrl: avatars[i],
        latitude: lat,
        longitude: lng,
        age: 22 + (i % 8),
        location: 'District ${i + 1}',
        distance: dist,
        bio: bios[i],
        locationUpdatedAt: now.subtract(Duration(minutes: i * 5)),
      );
    });
  }
}
