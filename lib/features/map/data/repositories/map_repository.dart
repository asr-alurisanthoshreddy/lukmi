import 'package:lukmi/features/map/data/mock/map_mock_data.dart';
import 'package:lukmi/features/map/models/map_user.dart';

abstract class MapRepository {
  Future<List<MapUser>> getVisibleUsers();
}

class MockMapRepository implements MapRepository {
  @override
  Future<List<MapUser>> getVisibleUsers() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MapMockData.getMockMapUsers();
  }
}
