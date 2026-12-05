import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:lukmi/features/account/data/repositories/account_repository.dart';
import 'package:lukmi/features/account/models/account_info.dart';

final accountRepositoryProvider = Provider<AccountRepository>((ref) {
  return MockAccountRepository();
});

class AccountState {
  final SecurityOptionStatus securityStatus;
  final ContactSyncStatus contactSyncStatus;
  final IdentityVerificationInfo verificationInfo;
  final List<AccountExportRequest> exportRequests;
  final bool isLoading;

  const AccountState({
    this.securityStatus = const SecurityOptionStatus(),
    this.contactSyncStatus = const ContactSyncStatus(),
    this.verificationInfo = const IdentityVerificationInfo(),
    this.exportRequests = const [],
    this.isLoading = true,
  });

  AccountState copyWith({
    SecurityOptionStatus? securityStatus,
    ContactSyncStatus? contactSyncStatus,
    IdentityVerificationInfo? verificationInfo,
    List<AccountExportRequest>? exportRequests,
    bool? isLoading,
  }) {
    return AccountState(
      securityStatus: securityStatus ?? this.securityStatus,
      contactSyncStatus: contactSyncStatus ?? this.contactSyncStatus,
      verificationInfo: verificationInfo ?? this.verificationInfo,
      exportRequests: exportRequests ?? this.exportRequests,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class AccountNotifier extends StateNotifier<AccountState> {
  final AccountRepository _repository;

  AccountNotifier(this._repository) : super(const AccountState()) {
    loadAccountDetails();
  }

  Future<void> loadAccountDetails() async {
    try {
      state = state.copyWith(isLoading: true);
      final sec = await _repository.getSecurityStatus();
      final sync = await _repository.getContactSyncStatus();
      final verif = await _repository.getIdentityVerificationInfo();
      final exports = await _repository.getExportRequests();

      state = state.copyWith(
        securityStatus: sec,
        contactSyncStatus: sync,
        verificationInfo: verif,
        exportRequests: exports,
        isLoading: false,
      );
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> toggleContactSync(bool enable) async {
    final updated = await _repository.toggleContactSync(enable);
    state = state.copyWith(contactSyncStatus: updated);
  }

  Future<void> requestVerification() async {
    final updated = await _repository.requestIdentityVerification();
    state = state.copyWith(verificationInfo: updated);
  }

  Future<void> requestDataExport() async {
    await _repository.requestDataExport();
    final exports = await _repository.getExportRequests();
    state = state.copyWith(exportRequests: exports);
  }
}

final accountProvider = StateNotifierProvider<AccountNotifier, AccountState>((ref) {
  final repo = ref.watch(accountRepositoryProvider);
  return AccountNotifier(repo);
});
