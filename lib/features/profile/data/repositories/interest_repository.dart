import '../mock/interest_mock_data.dart';
import '../../models/interest.dart';

abstract class InterestRepository {
  Future<List<Interest>> searchInterests(String query);
  Future<Interest> createCustomInterest(String name);
}

class MockInterestRepository implements InterestRepository {
  final List<Interest> _interests =
      List.from(InterestMockData.getMockInterests());

  @override
  Future<List<Interest>> searchInterests(String query) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return List.unmodifiable(_interests);

    return _interests
        .where((item) => item.name.toLowerCase().contains(q))
        .toList();
  }

  @override
  Future<Interest> createCustomInterest(String name) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final trimmedName = name.trim();
    final newInterest = Interest(
      id: 'custom_${DateTime.now().millisecondsSinceEpoch}',
      name: trimmedName,
      category: 'Custom',
      isGlobal: false,
      isCustom: true,
    );
    _interests.add(newInterest);
    return newInterest;
  }
}
