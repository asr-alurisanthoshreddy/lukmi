import '../mock/account_mock_data.dart';
import '../../models/account_info.dart';

abstract class AccountRepository {
  Future<SecurityOptionStatus> getSecurityStatus();
  Future<ContactSyncStatus> getContactSyncStatus();
  Future<ContactSyncStatus> toggleContactSync(bool enable);
  Future<IdentityVerificationInfo> getIdentityVerificationInfo();
  Future<IdentityVerificationInfo> requestIdentityVerification();
  Future<List<AccountExportRequest>> getExportRequests();
  Future<AccountExportRequest> requestDataExport();
}

class MockAccountRepository implements AccountRepository {
  ContactSyncStatus _contactSyncStatus = AccountMockData.getMockContactSyncStatus();
  IdentityVerificationInfo _verificationInfo = AccountMockData.getMockIdentityVerification();
  List<AccountExportRequest> _exportRequests = AccountMockData.getMockExportRequests();

  @override
  Future<SecurityOptionStatus> getSecurityStatus() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return AccountMockData.getMockSecurityStatus();
  }

  @override
  Future<ContactSyncStatus> getContactSyncStatus() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return _contactSyncStatus;
  }

  @override
  Future<ContactSyncStatus> toggleContactSync(bool enable) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _contactSyncStatus = _contactSyncStatus.copyWith(
      isSyncEnabled: enable,
      lastSyncedAt: enable ? DateTime.now() : null,
      syncedContactsCount: enable ? 142 : 0,
    );
    return _contactSyncStatus;
  }

  @override
  Future<IdentityVerificationInfo> getIdentityVerificationInfo() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return _verificationInfo;
  }

  @override
  Future<IdentityVerificationInfo> requestIdentityVerification() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _verificationInfo = _verificationInfo.copyWith(
      status: VerificationStatus.pending,
      submittedAt: DateTime.now(),
      note: 'Your identity verification documents are currently under review.',
    );
    return _verificationInfo;
  }

  @override
  Future<List<AccountExportRequest>> getExportRequests() async {
    await Future.delayed(const Duration(milliseconds: 150));
    return _exportRequests;
  }

  @override
  Future<AccountExportRequest> requestDataExport() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final newReq = AccountExportRequest(
      requestId: 'exp_${DateTime.now().millisecondsSinceEpoch}',
      status: ExportStatus.requested,
      requestedAt: DateTime.now(),
    );
    _exportRequests = [newReq, ..._exportRequests];
    return newReq;
  }
}
