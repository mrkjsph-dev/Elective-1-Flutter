import 'package:material_ui/material_ui.dart';

import 'report_draft.dart';

enum ReportStatus { inProgress, submitted, underReview }

class ReportItem {
  const ReportItem({
    required this.id,
    required this.title,
    required this.category,
    required this.location,
    required this.date,
    required this.status,
  });

  final String id;
  final String title;
  final String category;
  final String location;
  final String date;
  final ReportStatus status;
}

class ReportStore {
  static int _nextSequence = 419;

  static final ValueNotifier<List<ReportItem>> reports =
      ValueNotifier<List<ReportItem>>(const [
    ReportItem(
      id: 'DAS-2026-0418',
      title: 'Deep Pothole near Salitran Overpass',
      category: 'Roads & Potholes',
      location: 'Aguinaldo Hwy',
      date: 'Dec 1, 2026',
      status: ReportStatus.inProgress,
    ),
    ReportItem(
      id: 'DAS-2026-0415',
      title: 'Clogged Storm Drain on Sampaloc Ave',
      category: 'Drainage & Flood',
      location: 'Brgy. Sampaloc I',
      date: 'Nov 30, 2026',
      status: ReportStatus.submitted,
    ),
    ReportItem(
      id: 'DAS-2026-0409',
      title: 'Broken Streetlight near Sabang Elem. School',
      category: 'Streetlights',
      location: 'Brgy. Sabang',
      date: 'Nov 29, 2026',
      status: ReportStatus.underReview,
    ),
    ReportItem(
      id: 'DAS-2026-0404',
      title: 'Uncollected Garbage along Burol Main Rd',
      category: 'Waste Collection',
      location: 'Brgy. Burol I',
      date: 'Nov 27, 2026',
      status: ReportStatus.submitted,
    ),
    ReportItem(
      id: 'DAS-2026-0398',
      title: 'Flooded Gutter near Paliparan Market',
      category: 'Drainage & Flood',
      location: 'Brgy. Paliparan II',
      date: 'Nov 25, 2026',
      status: ReportStatus.inProgress,
    ),
  ]);

  static void addFromDraft(ReportDraft draft) {
    final now = DateTime.now();
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final formattedDate = '${months[now.month - 1]} ${now.day}, ${now.year}';
    final seq = (_nextSequence++).toString().padLeft(4, '0');

    final newItem = ReportItem(
      id: 'DAS-${now.year}-$seq',
      title: draft.description.trim().isEmpty
          ? '${draft.category ?? 'General'} Issue'
          : draft.description.trim(),
      category: draft.category ?? 'Roads & Potholes',
      location: draft.location.trim().isEmpty
          ? 'Barangay Salitran II'
          : draft.location.trim(),
      date: formattedDate,
      status: ReportStatus.submitted,
    );

    reports.value = [newItem, ...reports.value];
  }
}
