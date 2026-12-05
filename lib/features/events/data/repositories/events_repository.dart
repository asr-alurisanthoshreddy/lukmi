import '../mock/events_mock_data.dart';

abstract class EventsRepository {
  Future<List<String>> getCategories();
  Future<List<Map<String, dynamic>>> getRecommendedMovies();
  Future<List<Map<String, dynamic>>> getLiveEventOffers();
  Future<List<Map<String, dynamic>>> getParties();
}

class MockEventsRepository implements EventsRepository {
  @override
  Future<List<String>> getCategories() async {
    return EventsMockData.getCategories();
  }

  @override
  Future<List<Map<String, dynamic>>> getRecommendedMovies() async {
    return EventsMockData.getMovies();
  }

  @override
  Future<List<Map<String, dynamic>>> getLiveEventOffers() async {
    return EventsMockData.getLiveEvents();
  }

  @override
  Future<List<Map<String, dynamic>>> getParties() async {
    return EventsMockData.getParties();
  }
}
