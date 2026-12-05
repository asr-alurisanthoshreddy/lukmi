import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:lukmi/features/home/models/home_feed_item.dart';
import 'package:lukmi/features/activity/data/repositories/activity_repository.dart';
import 'package:lukmi/features/activity/models/activity_comment.dart';

final activityRepositoryProvider = Provider<ActivityRepository>((ref) {
  return MockActivityRepository();
});

class ActivityState {
  final List<HomeFeedItem> likedPosts;
  final List<ActivityComment> comments;
  final List<HomeFeedItem> savedPosts;
  final List<HomeFeedItem> archivedPosts;
  final bool isLoading;

  const ActivityState({
    this.likedPosts = const [],
    this.comments = const [],
    this.savedPosts = const [],
    this.archivedPosts = const [],
    this.isLoading = true,
  });

  ActivityState copyWith({
    List<HomeFeedItem>? likedPosts,
    List<ActivityComment>? comments,
    List<HomeFeedItem>? savedPosts,
    List<HomeFeedItem>? archivedPosts,
    bool? isLoading,
  }) {
    return ActivityState(
      likedPosts: likedPosts ?? this.likedPosts,
      comments: comments ?? this.comments,
      savedPosts: savedPosts ?? this.savedPosts,
      archivedPosts: archivedPosts ?? this.archivedPosts,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class ActivityNotifier extends StateNotifier<ActivityState> {
  final ActivityRepository _repository;

  ActivityNotifier(this._repository) : super(const ActivityState()) {
    loadActivityData();
  }

  Future<void> loadActivityData() async {
    try {
      state = state.copyWith(isLoading: true);
      final liked = await _repository.getLikedPosts();
      final coms = await _repository.getComments();
      final saved = await _repository.getSavedPosts();
      final archived = await _repository.getArchivedPosts();

      state = state.copyWith(
        likedPosts: liked,
        comments: coms,
        savedPosts: saved,
        archivedPosts: archived,
        isLoading: false,
      );
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }
}

final activityProvider = StateNotifierProvider<ActivityNotifier, ActivityState>((ref) {
  final repo = ref.watch(activityRepositoryProvider);
  return ActivityNotifier(repo);
});
