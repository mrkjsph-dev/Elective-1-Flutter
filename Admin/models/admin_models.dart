enum ReportStatus { pending, inProgress, resolved, rejected }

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
  });

  final String id;
  final String title;
  final String reporter;
  final String description;
  final String dateLabel;
  ReportStatus status;
  String crew;
  String rejectionReason;
  String photoUrl;
}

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
