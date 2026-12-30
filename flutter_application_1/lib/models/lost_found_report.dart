class LostFoundReport {
  final String id;
  final String? reporterId;
  final String reportType;
  final String animalType;
  final String description;
  final String location;
  final String contactNumber;
  final String? photoUrl;
  final String status;
  final DateTime createdAt;

  const LostFoundReport({
    required this.id,
    this.reporterId,
    required this.reportType,
    required this.animalType,
    required this.description,
    required this.location,
    required this.contactNumber,
    this.photoUrl,
    required this.status,
    required this.createdAt,
  });

  factory LostFoundReport.fromMap(Map<String, dynamic> map) {
    return LostFoundReport(
      id: map['id'] as String,
      reporterId: map['reporter_id'] as String?,
      reportType: (map['report_type'] as String?) ?? 'Lost',
      animalType: (map['animal_type'] as String?) ?? '',
      description: (map['description'] as String?) ?? '',
      location: (map['location'] as String?) ?? '',
      contactNumber: (map['contact_number'] as String?) ?? '',
      photoUrl: map['photo_url'] as String?,
      status: (map['status'] as String?) ?? 'Active',
      createdAt: DateTime.parse(map['created_at'].toString()),
    );
  }

  String get relativeDate {
    final now = DateTime.now();
    final local = createdAt.toLocal();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(local.year, local.month, local.day);
    final diff = today.difference(day).inDays;
    if (diff <= 0) return 'Reported today';
    if (diff == 1) return 'Reported yesterday';
    return 'Reported $diff days ago';
  }
}
