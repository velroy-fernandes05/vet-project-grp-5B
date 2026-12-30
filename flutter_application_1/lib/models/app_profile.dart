class AppProfile {
  final String id;
  final String role;
  final String fullName;
  final String email;
  final String? phone;
  final String? location;
  final Map<String, bool> notificationPreferences;
  final DateTime? createdAt;

  const AppProfile({
    required this.id,
    required this.role,
    required this.fullName,
    required this.email,
    this.phone,
    this.location,
    this.notificationPreferences = const {
      'appointment_reminders': true,
      'lost_found_updates': true,
      'vaccination_reminders': true,
      'push_notifications': true,
      'email_notifications': true,
    },
    this.createdAt,
  });

  bool get isClinicOwner => role == 'clinic_owner';

  factory AppProfile.fromMap(Map<String, dynamic> map) {
    final rawPrefs = map['notification_preferences'] as Map<String, dynamic>?;
    final prefs = <String, bool>{
      'appointment_reminders': true,
      'lost_found_updates': true,
      'vaccination_reminders': true,
      'push_notifications': true,
      'email_notifications': true,
    };
    if (rawPrefs != null) {
      rawPrefs.forEach((key, value) {
        if (value is bool) prefs[key] = value;
      });
    }

    return AppProfile(
      id: map['id'] as String,
      role: (map['role'] as String?) ?? 'pet_owner',
      fullName: (map['full_name'] as String?) ?? '',
      email: (map['email'] as String?) ?? '',
      phone: map['phone'] as String?,
      location: map['location'] as String?,
      notificationPreferences: prefs,
      createdAt: map['created_at'] != null
          ? DateTime.tryParse(map['created_at'].toString())
          : null,
    );
  }
}
