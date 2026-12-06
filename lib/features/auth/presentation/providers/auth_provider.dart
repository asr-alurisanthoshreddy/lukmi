import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:lukmi/features/auth/data/repositories/auth_repository.dart';
import 'package:lukmi/features/auth/models/auth_user.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return MockAuthRepository();
});

class AuthState {
  final AuthUser? user;
  final bool isLoading;
  final String? errorMessage;
  final String? successMessage;

  const AuthState({
    this.user,
    this.isLoading = true,
    this.errorMessage,
    this.successMessage,
  });

  AuthState copyWith({
    AuthUser? user,
    bool? isLoading,
    String? errorMessage,
    String? successMessage,
  }) {
    return AuthState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;

  AuthNotifier(this._repository) : super(const AuthState()) {
    checkInitialAuth();
  }

  Future<void> checkInitialAuth() async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);
      final user = await _repository.getInitialUser();
      state = state.copyWith(user: user, isLoading: false);
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<bool> signUp({
    required String name,
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);
      final isAvailable = await _repository.checkUsernameAvailable(username);
      if (!isAvailable) {
        state = state.copyWith(
          isLoading: false,
          errorMessage: 'Username @$username is already taken.',
        );
        return false;
      }

      final user = await _repository.signUp(
        name: name,
        username: username,
        email: email,
        password: password,
      );

      state = state.copyWith(user: user, isLoading: false);
      return true;
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Registration failed. Please try again.',
      );
      return false;
    }
  }

  Future<bool> signIn({
    required String identifier,
    required String password,
  }) async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);
      final user = await _repository.signIn(
        identifier: identifier,
        password: password,
      );
      state = state.copyWith(user: user, isLoading: false);
      return true;
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Invalid credentials. Please check and try again.',
      );
      return false;
    }
  }

  Future<void> setOnboardingCompleted(bool completed) async {
    await _repository.setOnboardingCompleted(completed);
    if (state.user != null) {
      state = state.copyWith(
        user: state.user!.copyWith(isOnboardingCompleted: completed),
      );
    }
  }

  Future<void> signOut() async {
    await _repository.signOut();
    state = const AuthState(user: null, isLoading: false);
  }

  void updateUserLanguage(String language, String languageCode) {
    if (state.user != null) {
      final updated = state.user!.copyWith(
        selectedLanguage: language,
        selectedLanguageCode: languageCode,
      );
      _repository.signUp(
        name: updated.name,
        username: updated.username,
        email: updated.email,
        password: '***',
      );
      state = state.copyWith(user: updated);
    }
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return AuthNotifier(repo);
});
