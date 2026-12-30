import 'package:material_ui/material_ui.dart';

class Clinic {
  final String id;
  final String? ownerId;
  final String name;
  final String category;
  final String? phone;
  final String? email;
  final String? address;
  final String? about;
  final List<String> photoUrls;

  const Clinic({
    required this.id,
    this.ownerId,
    required this.name,
    required this.category,
    this.phone,
    this.email,
    this.address,
    this.about,
    this.photoUrls = const [],
  });

  factory Clinic.fromMap(Map<String, dynamic> map) {
    final photos = map['photo_urls'] as List<dynamic>? ?? const [];
    return Clinic(
      id: map['id'] as String,
      ownerId: map['owner_id'] as String?,
      name: (map['name'] as String?) ?? '',
      category: (map['category'] as String?) ?? 'Vets',
      phone: map['phone'] as String?,
      email: map['email'] as String?,
      address: map['address'] as String?,
      about: map['about'] as String?,
      photoUrls: photos.map((e) => e.toString()).toList(),
    );
  }
}

class ClinicHour {
  final String? id;
  final String clinicId;
  final String dayOfWeek;
  final bool isOpen;
  final TimeOfDay openTime;
  final TimeOfDay closeTime;

  const ClinicHour({
    this.id,
    required this.clinicId,
    required this.dayOfWeek,
    required this.isOpen,
    required this.openTime,
    required this.closeTime,
  });

  factory ClinicHour.fromMap(Map<String, dynamic> map) {
    return ClinicHour(
      id: map['id'] as String?,
      clinicId: map['clinic_id'] as String,
      dayOfWeek: map['day_of_week'] as String,
      isOpen: (map['is_open'] as bool?) ?? true,
      openTime: parsePgTime((map['open_time'] as String?) ?? '09:00:00'),
      closeTime: parsePgTime((map['close_time'] as String?) ?? '18:00:00'),
    );
  }

  static TimeOfDay parsePgTime(String value) {
    final parts = value.split(':');
    final hour = int.tryParse(parts[0]) ?? 9;
    final minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;
    return TimeOfDay(hour: hour, minute: minute);
  }

  static String toPgTime(TimeOfDay time) {
    final h = time.hour.toString().padLeft(2, '0');
    final m = time.minute.toString().padLeft(2, '0');
    return '$h:$m:00';
  }
}
