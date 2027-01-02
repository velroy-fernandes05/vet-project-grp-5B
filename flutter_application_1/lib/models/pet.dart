class Pet {
  final int id;
  final String ownerId;
  final String name;
  final String species;
  final String breed;
  final String gender;
  final int age;
  final DateTime? dateOfBirth;
  final double? weightKg;
  final String healthStatus;
  final String? location;

  const Pet({
    this.id = 0,
    this.ownerId = '',
    required this.name,
    required this.species,
    this.breed = '',
    this.gender = 'Unknown',
    this.age = 0,
    this.dateOfBirth,
    this.weightKg,
    this.healthStatus = 'Healthy',
    this.location,
  });

  String get animalType => species;

  String get formattedDateOfBirth {
    if (dateOfBirth == null) return 'Not provided';
    return '${dateOfBirth!.day}/${dateOfBirth!.month}/${dateOfBirth!.year}';
  }

  String get formattedWeight {
    if (weightKg == null) return 'Not provided';
    return '$weightKg kg';
  }

  factory Pet.fromMap(Map<String, dynamic> map) {
    final weightRaw = map['weight_kg'];
    return Pet(
      id: (map['id'] as num).toInt(),
      ownerId: (map['owner_id'] as String?) ?? '',
      name: (map['name'] as String?) ?? '',
      species: (map['species'] as String?) ?? 'Dog',
      breed: (map['breed'] as String?) ?? '',
      gender: (map['gender'] as String?) ?? 'Unknown',
      age: (map['age'] as num?)?.toInt() ?? 0,
      dateOfBirth: map['date_of_birth'] != null
          ? DateTime.tryParse(map['date_of_birth'].toString())
          : null,
      weightKg: weightRaw != null ? (weightRaw as num).toDouble() : null,
      healthStatus: (map['health_status'] as String?) ?? 'Healthy',
      location: map['location'] as String?,
    );
  }

  String get displayAge {
    if (dateOfBirth != null) {
      final now = DateTime.now();
      int years = now.year - dateOfBirth!.year;
      if (now.month < dateOfBirth!.month ||
          (now.month == dateOfBirth!.month && now.day < dateOfBirth!.day)) {
        years--;
      }
      if (years > 0) return '$years ${years == 1 ? 'year' : 'years'} old';
      final months = ((now.year - dateOfBirth!.year) * 12) +
          (now.month - dateOfBirth!.month);
      if (months > 0) return '$months ${months == 1 ? 'month' : 'months'} old';
      return 'Under 1 month';
    }
    if (age > 0) return '$age ${age == 1 ? 'year' : 'years'} old';
    return 'Healthy';
  }
}

class PetRecord {
  final String id;
  final int petId;
  final String recordType;
  final String title;
  final String? notes;
  final String? clinicName;
  final String? fileName;
  final DateTime recordDate;
  final DateTime? nextDueDate;
  final String? documentUrl;

  const PetRecord({
    required this.id,
    required this.petId,
    required this.recordType,
    required this.title,
    this.notes,
    this.clinicName,
    this.fileName,
    required this.recordDate,
    this.nextDueDate,
    this.documentUrl,
  });

  factory PetRecord.fromMap(Map<String, dynamic> map) {
    return PetRecord(
      id: map['id'] as String,
      petId: (map['pet_id'] as num).toInt(),
      recordType: (map['record_type'] as String?) ?? 'medical_record',
      title: (map['title'] as String?) ?? '',
      notes: map['notes'] as String?,
      clinicName: map['clinic_name'] as String?,
      fileName: map['file_name'] as String?,
      recordDate: DateTime.parse(map['record_date'].toString()),
      nextDueDate: map['next_due_date'] != null
          ? DateTime.tryParse(map['next_due_date'].toString())
          : null,
      documentUrl: map['document_url'] as String?,
    );
  }

  static String formatShortDate(DateTime? d) {
    if (d == null) return 'Not set';
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year}';
  }
}
