import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../discovery/models/discovery_profile.dart';
import '../../../stories/models/story_preview.dart';
import '../../data/repositories/home_repository.dart';
import '../../models/home_feed_item.dart';

final homeTabReselectProvider = StateProvider<int>((ref) => 0);

class HomeState {
  final List<StoryPreview> stories;
  final List<DiscoveryProfile> discoveryProfiles;
  final List<HomeFeedItem> feedItems;
  
  final bool storiesLoading;
  final bool discoveryLoading;
  final bool feedLoading;
  
  final bool loadingMoreFeed;
  final bool hasMoreFeed;

  const HomeState({
    this.stories = const [],
    this.discoveryProfiles = const [],
    this.feedItems = const [],
    this.storiesLoading = true,
    this.discoveryLoading = true,
    this.feedLoading = true,
    this.loadingMoreFeed = false,
    this.hasMoreFeed = true,
  });

  HomeState copyWith({
    List<StoryPreview>? stories,
    List<DiscoveryProfile>? discoveryProfiles,
    List<HomeFeedItem>? feedItems,
    bool? storiesLoading,
    bool? discoveryLoading,
    bool? feedLoading,
    bool? loadingMoreFeed,
    bool? hasMoreFeed,
  }) {
    return HomeState(
      stories: stories ?? this.stories,
      discoveryProfiles: discoveryProfiles ?? this.discoveryProfiles,
      feedItems: feedItems ?? this.feedItems,
      storiesLoading: storiesLoading ?? this.storiesLoading,
      discoveryLoading: discoveryLoading ?? this.discoveryLoading,
      feedLoading: feedLoading ?? this.feedLoading,
      loadingMoreFeed: loadingMoreFeed ?? this.loadingMoreFeed,
      hasMoreFeed: hasMoreFeed ?? this.hasMoreFeed,
    );
  }
}

class HomeNotifier extends StateNotifier<HomeState> {
  final HomeRepository _repository;

  HomeNotifier(this._repository) : super(const HomeState()) {
    loadAll();
  }

  /// Sorts stories: current user first, then unseen stories, then seen stories
  List<StoryPreview> _sortStories(List<StoryPreview> stories) {
    final currentUserStories = stories
        .where((s) => s.userId == 'user_0' || s.userName == 'Your story')
        .toList();
    final otherStories = stories
        .where((s) => !(s.userId == 'user_0' || s.userName == 'Your story'))
        .toList();

    final unseenOthers = otherStories.where((s) => s.hasUnseenStory).toList();
    final seenOthers = otherStories.where((s) => !s.hasUnseenStory).toList();

    return [...currentUserStories, ...unseenOthers, ...seenOthers];
  }

  Future<void> loadAll() async {
    loadStories();
    loadDiscovery();
    loadFeed();
  }

  Future<void> loadStories() async {
    try {
      state = state.copyWith(storiesLoading: true);
      final res = await _repository.getStories();
      state = state.copyWith(stories: _sortStories(res), storiesLoading: false);
    } catch (_) {
      state = state.copyWith(storiesLoading: false);
    }
  }

  /// Marks a specific story item as seen and reorders story list
  void markStoryItemSeen({required String userId, required String storyItemId}) {
    final updatedStories = state.stories.map((story) {
      if (story.userId == userId) {
        final updatedItems = story.items.map((item) {
          if (item.id == storyItemId) {
            return item.copyWith(isSeen: true);
          }
          return item;
        }).toList();
        return story.copyWith(items: updatedItems);
      }
      return story;
    }).toList();

    state = state.copyWith(stories: _sortStories(updatedStories));
  }

  Future<void> loadDiscovery() async {
    try {
      state = state.copyWith(discoveryLoading: true);
      final res = await _repository.getDiscoveryProfiles();
      state = state.copyWith(discoveryProfiles: res, discoveryLoading: false);
    } catch (_) {
      state = state.copyWith(discoveryLoading: false);
    }
  }

  Future<void> loadFeed() async {
    try {
      state = state.copyWith(feedLoading: true);
      final res = await _repository.getFeedItems();
      state = state.copyWith(feedItems: res, feedLoading: false, hasMoreFeed: true);
    } catch (_) {
      state = state.copyWith(feedLoading: false);
    }
  }

  Future<void> loadMoreFeed() async {
    if (state.loadingMoreFeed || !state.hasMoreFeed) return;
    try {
      state = state.copyWith(loadingMoreFeed: true);
      final res = await _repository.getFeedItems();
      if (res.isEmpty) {
        state = state.copyWith(loadingMoreFeed: false, hasMoreFeed: false);
      } else {
        state = state.copyWith(
          feedItems: [...state.feedItems, ...res],
          loadingMoreFeed: false,
        );
      }
    } catch (_) {
      state = state.copyWith(loadingMoreFeed: false);
    }
  }

  void toggleLike(String id) {
    state = state.copyWith(
      feedItems: state.feedItems.map((item) {
        if (item.id == id) {
          final nextLiked = !item.isLiked;
          return item.copyWith(
            isLiked: nextLiked,
            likesCount: item.likesCount + (nextLiked ? 1 : -1),
          );
        }
        return item;
      }).toList(),
    );
  }

  Future<void> toggleFollow(String profileId) async {
    state = state.copyWith(
      discoveryProfiles: state.discoveryProfiles.map((p) {
        if (p.id == profileId) {
          return p.copyWith(isFollowing: !p.isFollowing);
        }
        return p;
      }).toList(),
    );
    await _repository.followUser(profileId);
  }

  Future<void> joinEvent(String id) async {
    state = state.copyWith(
      feedItems: state.feedItems.map((item) {
        if (item.id == id) {
          return item.copyWith(isJoined: true);
        }
        return item;
      }).toList(),
    );
    await _repository.joinEvent(id);
  }
}

final homeRepositoryProvider = Provider<HomeRepository>((ref) => MockHomeRepository());

final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  final repo = ref.watch(homeRepositoryProvider);
  return HomeNotifier(repo);
});
