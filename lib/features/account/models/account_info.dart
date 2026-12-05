class SecurityOptionStatus {
  final bool is2faEnabled;
  final int activeSessionsCount;
  final String securityCheckStatus;

  const SecurityOptionStatus({
    this.is2faEnabled = false,
    this.activeSessionsCount = 2,
    this.securityCheckStatus = 'No issues found',
  });
}

class ContactSyncStatus {
  final bool isSyncEnabled;
  final DateTime? lastSyncedAt;
  final int syncedContactsCount;

  const ContactSyncStatus({
    this.isSyncEnabled = false,
    this.lastSyncedAt,
    this.syncedContactsCount = 0,
  });

  ContactSyncStatus copyWith({
    bool? isSyncEnabled,
    DateTime? lastSyncedAt,
    int? syncedContactsCount,
  }) {
    return ContactSyncStatus(
      isSyncEnabled: isSyncEnabled ?? this.isSyncEnabled,
      lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
      syncedContactsCount: syncedContactsCount ?? this.syncedContactsCount,
    );
  }
}

enum VerificationStatus {
  notVerified,
  pending,
  verified,
}

class IdentityVerificationInfo {
  final VerificationStatus status;
  final DateTime? submittedAt;
  final String? note;

  const IdentityVerificationInfo({
    this.status = VerificationStatus.notVerified,
    this.submittedAt,
    this.note,
  });

  IdentityVerificationInfo copyWith({
    VerificationStatus? status,
    DateTime? submittedAt,
    String? note,
  }) {
    return IdentityVerificationInfo(
      status: status ?? this.status,
      submittedAt: submittedAt ?? this.submittedAt,
      note: note ?? this.note,
    );
  }
}

enum ExportStatus {
  none,
  requested,
  processing,
  ready,
}

class AccountExportRequest {
  final String requestId;
  final ExportStatus status;
  final DateTime requestedAt;
  final String? downloadUrl;

  const AccountExportRequest({
    required this.requestId,
    required this.status,
    required this.requestedAt,
    this.downloadUrl,
  });
}
