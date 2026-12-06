import 'package:lukmi/features/auth/data/mock/auth_mock_data.dart';
import 'package:lukmi/features/auth/models/auth_user.dart';

abstract class AuthRepository {
  Future<AuthUser?> getInitialUser();
  Future<AuthUser> signUp({
    required String name,
    required String username,
    required String email,
    required String password,
  });
  Future<AuthUser> signIn({
    required String identifier,
    required String password,
  });
  Future<void> signOut();
  Future<void> setOnboardingCompleted(bool completed);
  Future<bool> checkUsernameAvailable(String username);
}

class MockAuthRepository implements AuthRepository {
  @override
  Future<AuthUser?> getInitialUser() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return await AuthMockData.getStoredUser();
  }

  @override
  Future<AuthUser> signUp({
    required String name,
    required String username,
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final cleanUsername = username.replaceAll('@', '').trim().toLowerCase();

    final newUser = AuthUser(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      name: name.trim(),
      username: cleanUsername,
      email: email.trim().toLowerCase(),
      avatarUrl:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=300&q=80',
      isAuthenticated: true,
      isOnboardingCompleted: false,
    );

    await AuthMockData.saveUser(newUser);
    return newUser;
  }

  @override
  Future<AuthUser> signIn({
    required String identifier,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final existingUser = await AuthMockData.getStoredUser();

    if (existingUser != null) {
      return existingUser.copyWith(isAuthenticated: true);
    }

    // Default mock user login if none saved yet
    final mockUser = AuthUser(
      id: 'usr_demo_100',
      name: 'Alex Morgan',
      username: 'alex_morgan',
      email: identifier.contains('@') ? identifier : 'alex@lukmi.app',
      avatarUrl:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=300&q=80',
      isAuthenticated: true,
      isOnboardingCompleted: false,
    );

    await AuthMockData.saveUser(mockUser);
    return mockUser;
  }

  @override
  Future<void> signOut() async {
    await AuthMockData.clearSession();
  }

  @override
  Future<void> setOnboardingCompleted(bool completed) async {
    await AuthMockData.setOnboardingCompleted(completed);
  }

  @override
  Future<bool> checkUsernameAvailable(String username) async {
    await Future.delayed(const Duration(milliseconds: 150));
    final clean = username.replaceAll('@', '').trim().toLowerCase();
    if (clean == 'admin' || clean == 'taken') return false;
    return true;
  }
}
