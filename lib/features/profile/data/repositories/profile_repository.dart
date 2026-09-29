import 'package:lukmi/features/home/data/mock/mock_data.dart';
import 'package:lukmi/features/profile/models/user_profile.dart';

abstract class ProfileRepository {
  Future<UserProfile> getCurrentUser();
}

class MockProfileRepository implements ProfileRepository {
  @override
  Future<UserProfile> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MockData.getMockUserProfile();
  }
}
