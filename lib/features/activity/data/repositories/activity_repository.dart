import 'package:lukmi/features/home/models/home_feed_item.dart';
import '../mock/activity_mock_data.dart';
import '../../models/activity_comment.dart';

abstract class ActivityRepository {
  Future<List<HomeFeedItem>> getLikedPosts();
  Future<List<ActivityComment>> getComments();
  Future<List<HomeFeedItem>> getSavedPosts();
  Future<List<HomeFeedItem>> getArchivedPosts();
}

class MockActivityRepository implements ActivityRepository {
  @override
  Future<List<HomeFeedItem>> getLikedPosts() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return ActivityMockData.getMockLikedPosts();
  }

  @override
  Future<List<ActivityComment>> getComments() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return ActivityMockData.getMockComments();
  }

  @override
  Future<List<HomeFeedItem>> getSavedPosts() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return ActivityMockData.getMockSavedPosts();
  }

  @override
  Future<List<HomeFeedItem>> getArchivedPosts() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return ActivityMockData.getMockArchivedPosts();
  }
}
