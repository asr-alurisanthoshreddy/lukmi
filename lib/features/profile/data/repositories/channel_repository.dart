import '../mock/channel_mock_data.dart';
import '../../models/connected_channel.dart';

abstract class ChannelRepository {
  Future<List<ConnectedChannel>> getAvailableChannels();
  Future<List<ConnectedChannel>> searchChannels(String query);
}

class MockChannelRepository implements ChannelRepository {
  @override
  Future<List<ConnectedChannel>> getAvailableChannels() async {
    await Future.delayed(const Duration(milliseconds: 100));
    return ChannelMockData.getAvailableChannels();
  }

  @override
  Future<List<ConnectedChannel>> searchChannels(String query) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final q = query.trim().toLowerCase();
    final all = ChannelMockData.getAvailableChannels();
    if (q.isEmpty) return all;
    return all.where((c) => c.displayName.toLowerCase().contains(q)).toList();
  }
}
