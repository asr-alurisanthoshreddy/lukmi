import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:lukmi/features/profile/data/repositories/channel_repository.dart';
import 'package:lukmi/features/profile/data/repositories/interest_repository.dart';
import 'package:lukmi/features/profile/data/repositories/profile_repository.dart';
import 'package:lukmi/features/profile/models/connected_channel.dart';
import 'package:lukmi/features/profile/models/interest.dart';
import 'package:lukmi/features/profile/models/user_profile.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return MockProfileRepository();
});

final interestRepositoryProvider = Provider<InterestRepository>((ref) {
  return MockInterestRepository();
});

final channelRepositoryProvider = Provider<ChannelRepository>((ref) {
  return MockChannelRepository();
});

class ProfileState {
  final UserProfile? user;
  final bool isLoading;
  final bool isSaving;
  final String? errorMessage;
  final String? successMessage;

  const ProfileState({
    this.user,
    this.isLoading = true,
    this.isSaving = false,
    this.errorMessage,
    this.successMessage,
  });

  ProfileState copyWith({
    UserProfile? user,
    bool? isLoading,
    bool? isSaving,
    String? errorMessage,
    String? successMessage,
  }) {
    return ProfileState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      isSaving: isSaving ?? this.isSaving,
      errorMessage: errorMessage,
      successMessage: successMessage,
    );
  }
}

class ProfileNotifier extends StateNotifier<ProfileState> {
  final ProfileRepository _profileRepository;
  final InterestRepository _interestRepository;

  ProfileNotifier(
    this._profileRepository,
    this._interestRepository,
  ) : super(const ProfileState()) {
    loadProfile();
  }

  Future<void> loadProfile() async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);
      final user = await _profileRepository.getCurrentUser();
      state = state.copyWith(user: user, isLoading: false);
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load user profile',
      );
    }
  }

  Future<bool> saveProfile(UserProfile updatedUser) async {
    try {
      state = state.copyWith(isSaving: true, errorMessage: null);
      final savedUser = await _profileRepository.saveProfile(updatedUser);
      state = state.copyWith(
        user: savedUser,
        isSaving: false,
        successMessage: 'Profile saved successfully',
      );
      return true;
    } catch (_) {
      state = state.copyWith(
        isSaving: false,
        errorMessage: 'Failed to save profile changes',
      );
      return false;
    }
  }

  Future<Interest> createCustomInterest(String name) async {
    return await _interestRepository.createCustomInterest(name);
  }

  Future<bool> checkUsernameAvailability(String username) async {
    return await _profileRepository.checkUsernameAvailability(username);
  }
}

final profileProvider =
    StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
  final profileRepo = ref.watch(profileRepositoryProvider);
  final interestRepo = ref.watch(interestRepositoryProvider);
  return ProfileNotifier(profileRepo, interestRepo);
});
