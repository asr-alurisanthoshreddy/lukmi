import 'package:flutter_riverpod/legacy.dart';
import 'package:lukmi/features/discovery/models/discovery_profile.dart';
import 'package:lukmi/features/home/data/repositories/home_repository.dart';
import 'package:lukmi/features/home/presentation/providers/home_provider.dart';

class DiscoveryState {
  final List<DiscoveryProfile> allProfiles;
  final String searchQuery;
  final String selectedCategory;
  final bool isLoading;

  const DiscoveryState({
    this.allProfiles = const [],
    this.searchQuery = '',
    this.selectedCategory = 'All',
    this.isLoading = true,
  });

  List<String> get categories => const [
        'All',
        'Music',
        'Gaming',
        'Art',
        'Travel',
        'Sports',
        'Tech',
      ];

  List<DiscoveryProfile> get filteredProfiles {
    List<DiscoveryProfile> result = allProfiles;

    // 1. Filter by category
    if (selectedCategory != 'All') {
      final catLower = selectedCategory.toLowerCase();
      result = result.where((p) {
        return p.interests.any((interest) => interest.toLowerCase() == catLower);
      }).toList();
    }

    // 2. Filter by search query (name, location, or interests)
    if (searchQuery.trim().isNotEmpty) {
      final query = searchQuery.trim().toLowerCase();
      result = result.where((p) {
        final matchesName = p.name.toLowerCase().contains(query);
        final matchesLocation = p.location.toLowerCase().contains(query);
        final matchesInterest =
            p.interests.any((i) => i.toLowerCase().contains(query));
        return matchesName || matchesLocation || matchesInterest;
      }).toList();
    }

    return result;
  }

  DiscoveryState copyWith({
    List<DiscoveryProfile>? allProfiles,
    String? searchQuery,
    String? selectedCategory,
    bool? isLoading,
  }) {
    return DiscoveryState(
      allProfiles: allProfiles ?? this.allProfiles,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class DiscoveryNotifier extends StateNotifier<DiscoveryState> {
  final HomeRepository _repository;

  DiscoveryNotifier(this._repository) : super(const DiscoveryState()) {
    loadDiscoveryProfiles();
  }

  Future<void> loadDiscoveryProfiles() async {
    try {
      state = state.copyWith(isLoading: true);
      final list = await _repository.getDiscoveryProfiles();
      state = state.copyWith(allProfiles: list, isLoading: false);
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void selectCategory(String category) {
    state = state.copyWith(selectedCategory: category);
  }

  Future<void> toggleFollow(String profileId) async {
    final updatedList = state.allProfiles.map((p) {
      if (p.id == profileId) {
        return p.copyWith(isFollowing: !p.isFollowing);
      }
      return p;
    }).toList();

    state = state.copyWith(allProfiles: updatedList);
    await _repository.followUser(profileId);
  }
}

final discoveryProvider =
    StateNotifierProvider<DiscoveryNotifier, DiscoveryState>((ref) {
  final repo = ref.watch(homeRepositoryProvider);
  return DiscoveryNotifier(repo);
});
