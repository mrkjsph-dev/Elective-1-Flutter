import 'dart:typed_data';

// ======================================================
// REPORT STATUS
// ======================================================

enum ReportStatus { pending, inProgress, resolved, rejected }

// ======================================================
// REPORT STATUS LABELS
// ======================================================

extension ReportStatusLabel on ReportStatus {
  String get label {
    switch (this) {
      case ReportStatus.pending:
        return 'Pending';
      case ReportStatus.inProgress:
        return 'In Progress';
      case ReportStatus.resolved:
        return 'Resolved';
      case ReportStatus.rejected:
        return 'Rejected';
    }
  }
}

// ======================================================
// CITIZEN REPORT MODEL
// ======================================================

class CitizenReport {
  CitizenReport({
    required this.id,
    required this.title,
    required this.reporter,
    required this.description,
    required this.dateLabel,
    this.status = ReportStatus.pending,
    this.crew = '',
    this.rejectionReason = '',
    this.photoUrl = '',
    this.resolutionPhotoBytes,
    this.isResolutionPhotoVisible = true,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  // Report information
  final String id;
  final String title;
  final String reporter;
  final String description;
  final String dateLabel;

  // Actual report creation date
  final DateTime createdAt;

  // Processing information
  ReportStatus status;
  String crew;
  String rejectionReason;

  // Original resident-submitted photo
  String photoUrl;

  // Admin-uploaded resolution evidence
  Uint8List? resolutionPhotoBytes;
  bool isResolutionPhotoVisible;
}

// ======================================================
// SYSTEM USER MODEL
// ======================================================

class SystemUser {
  const SystemUser({
    required this.name,
    required this.email,
    required this.role,
  });

  final String name;
  final String email;
  final String role;
}
