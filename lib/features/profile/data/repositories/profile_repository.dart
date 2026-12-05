import '../mock/profile_mock_data.dart';
import '../../models/user_profile.dart';

abstract class ProfileRepository {
  Future<UserProfile> getCurrentUser();
  Future<UserProfile> saveProfile(UserProfile profile);
  Future<bool> checkUsernameAvailability(String username);
}

class MockProfileRepository implements ProfileRepository {
  UserProfile? _cachedUser;

  @override
  Future<UserProfile> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _cachedUser ??= ProfileMockData.getMockProfile();
    return _cachedUser!;
  }

  @override
  Future<UserProfile> saveProfile(UserProfile profile) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _cachedUser = profile.copyWith(updatedAt: DateTime.now());
    return _cachedUser!;
  }

  @override
  Future<bool> checkUsernameAvailability(String username) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final clean = username.replaceAll('@', '').trim().toLowerCase();
    if (clean == 'taken' || clean == 'admin') return false;
    return true;
  }
}
