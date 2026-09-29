import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:lukmi/features/map/data/repositories/map_repository.dart';
import 'package:lukmi/features/map/models/map_user.dart';

final mapRepositoryProvider = Provider<MapRepository>((ref) {
  return MockMapRepository();
});

class MapState {
  final List<MapUser> users;
  final MapUser? selectedUser;
  final bool isLoading;
  final String? errorMessage;

  const MapState({
    this.users = const [],
    this.selectedUser,
    this.isLoading = true,
    this.errorMessage,
  });

  MapState copyWith({
    List<MapUser>? users,
    MapUser? selectedUser,
    bool? isLoading,
    String? errorMessage,
  }) {
    return MapState(
      users: users ?? this.users,
      selectedUser: selectedUser,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class MapNotifier extends StateNotifier<MapState> {
  final MapRepository _repository;

  MapNotifier(this._repository) : super(const MapState()) {
    loadVisibleUsers();
  }

  Future<void> loadVisibleUsers() async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);
      final users = await _repository.getVisibleUsers();
      state = state.copyWith(users: users, isLoading: false);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load map users',
      );
    }
  }

  void selectUser(MapUser? user) {
    state = MapState(
      users: state.users,
      selectedUser: user,
      isLoading: state.isLoading,
      errorMessage: state.errorMessage,
    );
  }

  void clearSelectedUser() {
    selectUser(null);
  }
}

final mapProvider = StateNotifierProvider<MapNotifier, MapState>((ref) {
  final repository = ref.watch(mapRepositoryProvider);
  return MapNotifier(repository);
});
