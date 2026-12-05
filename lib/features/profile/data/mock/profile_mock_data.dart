import '../../models/connected_channel.dart';
import '../../models/interest.dart';
import '../../models/user_profile.dart';

class ProfileMockData {
  static UserProfile getMockProfile() {
    return UserProfile(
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
      interests: const [
        Interest(id: 'int_1', name: 'Photography', category: 'Creative'),
        Interest(id: 'int_4', name: 'Travel', category: 'Lifestyle'),
        Interest(id: 'int_5', name: 'Music', category: 'Entertainment'),
        Interest(id: 'int_8', name: 'Tech', category: 'Technology'),
      ],
      connectedChannels: const [
        ConnectedChannel(
          id: 'conn_1',
          channelType: ConnectedChannelType.instagram,
          displayName: 'Instagram',
          username: 'alex_morgan_art',
          profileUrl: 'https://instagram.com/alex_morgan_art',
          isConnected: true,
        ),
        ConnectedChannel(
          id: 'conn_2',
          channelType: ConnectedChannelType.linkedin,
          displayName: 'LinkedIn',
          username: 'alex-morgan-creator',
          profileUrl: 'https://linkedin.com/in/alex-morgan-creator',
          isConnected: true,
        ),
        ConnectedChannel(
          id: 'conn_3',
          channelType: ConnectedChannelType.facebook,
          displayName: 'Facebook',
          username: 'alexmorganofficial',
          profileUrl: 'https://facebook.com/alexmorganofficial',
          isConnected: true,
        ),
        ConnectedChannel(
          id: 'conn_4',
          channelType: ConnectedChannelType.snapchat,
          displayName: 'Snapchat',
          username: 'alex_m_snap',
          profileUrl: 'https://snapchat.com/add/alex_m_snap',
          isConnected: true,
        ),
      ],
      postMediaUrls: const [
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
      taggedPostMediaUrls: const [
        'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=400&q=80',
        'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=400&q=80',
        'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=400&q=80',
      ],
      mentionedPostMediaUrls: const [
        'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80',
        'https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?auto=format&fit=crop&w=400&q=80',
      ],
      createdAt: DateTime.now().subtract(const Duration(days: 365)),
      updatedAt: DateTime.now(),
    );
  }
}
