import '../../models/account_info.dart';

class AccountMockData {
  static SecurityOptionStatus getMockSecurityStatus() {
    return const SecurityOptionStatus(
      is2faEnabled: false,
      activeSessionsCount: 2,
      securityCheckStatus: 'No issues found',
    );
  }

  static ContactSyncStatus getMockContactSyncStatus() {
    return const ContactSyncStatus(
      isSyncEnabled: false,
      lastSyncedAt: null,
      syncedContactsCount: 0,
    );
  }

  static IdentityVerificationInfo getMockIdentityVerification() {
    return const IdentityVerificationInfo(
      status: VerificationStatus.notVerified,
      submittedAt: null,
      note: 'Verify your identity to get the blue creator badge and unlocked features.',
    );
  }

  static List<AccountExportRequest> getMockExportRequests() {
    return [
      AccountExportRequest(
        requestId: 'exp_001',
        status: ExportStatus.none,
        requestedAt: DateTime.now().subtract(const Duration(days: 30)),
      ),
    ];
  }
}
