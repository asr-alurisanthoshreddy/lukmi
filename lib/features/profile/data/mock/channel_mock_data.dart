import '../../models/connected_channel.dart';

class ChannelMockData {
  static List<ConnectedChannel> getAvailableChannels() {
    return const [
      ConnectedChannel(
        id: 'ch_instagram',
        channelType: ConnectedChannelType.instagram,
        displayName: 'Instagram',
        username: '',
        profileUrl: 'https://instagram.com/',
      ),
      ConnectedChannel(
        id: 'ch_linkedin',
        channelType: ConnectedChannelType.linkedin,
        displayName: 'LinkedIn',
        username: '',
        profileUrl: 'https://linkedin.com/in/',
      ),
      ConnectedChannel(
        id: 'ch_facebook',
        channelType: ConnectedChannelType.facebook,
        displayName: 'Facebook',
        username: '',
        profileUrl: 'https://facebook.com/',
      ),
      ConnectedChannel(
        id: 'ch_snapchat',
        channelType: ConnectedChannelType.snapchat,
        displayName: 'Snapchat',
        username: '',
        profileUrl: 'https://snapchat.com/add/',
      ),
    ];
  }
}
