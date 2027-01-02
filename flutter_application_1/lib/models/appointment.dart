class Appointment {
  final String id;
  final int petId;
  final String ownerId;
  final String clinicId;
  final DateTime appointmentDate;
  final String appointmentTime;
  final String reason;
  final String status;

  final String? petName;
  final String? petBreed;
  final String? ownerName;
  final String? clinicName;
  final String? clinicAddress;

  const Appointment({
    required this.id,
    required this.petId,
    required this.ownerId,
    required this.clinicId,
    required this.appointmentDate,
    required this.appointmentTime,
    required this.reason,
    required this.status,
    this.petName,
    this.petBreed,
    this.ownerName,
    this.clinicName,
    this.clinicAddress,
  });

  factory Appointment.fromMap(Map<String, dynamic> map) {
    final pet = map['pets'] as Map<String, dynamic>?;
    final owner = map['profiles'] as Map<String, dynamic>?;
    final clinic = map['clinics'] as Map<String, dynamic>?;

    return Appointment(
      id: map['id'] as String,
      petId: (map['pet_id'] as num).toInt(),
      ownerId: map['owner_id'] as String,
      clinicId: map['clinic_id'] as String,
      appointmentDate: DateTime.parse(map['appointment_date'].toString()),
      appointmentTime: map['appointment_time'].toString(),
      reason: (map['reason'] as String?) ?? '',
      status: (map['status'] as String?) ?? 'Pending',
      petName: pet?['name'] as String?,
      petBreed: pet?['breed'] as String?,
      ownerName: owner?['full_name'] as String?,
      clinicName: clinic?['name'] as String?,
      clinicAddress: clinic?['address'] as String?,
    );
  }

  DateTime get fullDateTime {
    final parts = appointmentTime.split(':');
    final hour24 = int.tryParse(parts[0]) ?? 9;
    final minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;
    return DateTime(
      appointmentDate.year,
      appointmentDate.month,
      appointmentDate.day,
      hour24,
      minute,
    );
  }

  String get formattedDate {
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final wd = weekdays[appointmentDate.weekday - 1];
    final mo = months[appointmentDate.month - 1];
    return '$wd, ${appointmentDate.day} $mo ${appointmentDate.year}';
  }

  String get formattedTime {
    final parts = appointmentTime.split(':');
    final hour24 = int.tryParse(parts[0]) ?? 9;
    final minute = parts.length > 1 ? parts[1].padLeft(2, '0') : '00';
    final period = hour24 >= 12 ? 'PM' : 'AM';
    final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    return '${hour12.toString().padLeft(2, '0')}:$minute $period';
  }
}
