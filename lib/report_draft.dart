class ReportDraft {
  ReportDraft({
    this.category,
    this.description = '',
    this.location = '',
    this.photoPath,
  });

  final String? category;
  final String description;
  final String location;
  final String? photoPath;

  ReportDraft copyWith({
    String? category,
    String? description,
    String? location,
    String? photoPath,
  }) {
    return ReportDraft(
      category: category ?? this.category,
      description: description ?? this.description,
      location: location ?? this.location,
      photoPath: photoPath ?? this.photoPath,
    );
  }
}