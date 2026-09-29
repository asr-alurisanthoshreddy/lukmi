import '../../models/home_feed_item.dart';
import '../../../stories/models/story_preview.dart';
import '../../../discovery/models/discovery_profile.dart';
import '../mock/mock_data.dart';

abstract class HomeRepository {
  Future<List<StoryPreview>> getStories();
  Future<List<DiscoveryProfile>> getDiscoveryProfiles();
  Future<List<HomeFeedItem>> getFeedItems({String? cursor});
  Future<bool> followUser(String userId);
  Future<bool> joinEvent(String eventId);
}

class MockHomeRepository implements HomeRepository {
  @override
  Future<List<StoryPreview>> getStories() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return MockData.getMockStories();
  }

  @override
  Future<List<DiscoveryProfile>> getDiscoveryProfiles() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return MockData.getMockDiscoveryProfiles();
  }

  @override
  Future<List<HomeFeedItem>> getFeedItems({String? cursor}) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return MockData.getMockFeedItems();
  }

  @override
  Future<bool> followUser(String userId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    return true;
  }

  @override
  Future<bool> joinEvent(String eventId) async {
    await Future.delayed(const Duration(milliseconds: 250));
    return true;
  }
}
