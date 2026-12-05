import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../data/repositories/events_repository.dart';

final eventsRepositoryProvider = Provider<EventsRepository>((ref) {
  return MockEventsRepository();
});

class EventsState {
  final List<String> categories;
  final List<Map<String, dynamic>> movies;
  final List<Map<String, dynamic>> liveEvents;
  final List<Map<String, dynamic>> parties;
  final bool isLoading;

  const EventsState({
    this.categories = const [],
    this.movies = const [],
    this.liveEvents = const [],
    this.parties = const [],
    this.isLoading = true,
  });

  EventsState copyWith({
    List<String>? categories,
    List<Map<String, dynamic>>? movies,
    List<Map<String, dynamic>>? liveEvents,
    List<Map<String, dynamic>>? parties,
    bool? isLoading,
  }) {
    return EventsState(
      categories: categories ?? this.categories,
      movies: movies ?? this.movies,
      liveEvents: liveEvents ?? this.liveEvents,
      parties: parties ?? this.parties,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class EventsNotifier extends StateNotifier<EventsState> {
  final EventsRepository _repository;

  EventsNotifier(this._repository) : super(const EventsState()) {
    loadEvents();
  }

  Future<void> loadEvents() async {
    state = state.copyWith(isLoading: true);
    final cats = await _repository.getCategories();
    final movs = await _repository.getRecommendedMovies();
    final live = await _repository.getLiveEventOffers();
    final pts = await _repository.getParties();

    state = state.copyWith(
      categories: cats,
      movies: movs,
      liveEvents: live,
      parties: pts,
      isLoading: false,
    );
  }
}

final eventsProvider = StateNotifierProvider<EventsNotifier, EventsState>((ref) {
  final repo = ref.watch(eventsRepositoryProvider);
  return EventsNotifier(repo);
});
