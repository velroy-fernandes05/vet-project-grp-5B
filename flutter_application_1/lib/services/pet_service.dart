import '../core/supabase_config.dart';
import '../models/pet.dart';

class PetService {
  Future<List<Pet>> getMyPets() async {
    final user = supabase.auth.currentUser;
    if (user == null) return [];

    final rows = await supabase
        .from('pets')
        .select()
        .eq('owner_id', user.id)
        .order('created_at', ascending: true);

    return rows.map<Pet>((e) => Pet.fromMap(e)).toList();
  }

  Future<Pet> addPet({
    required String name,
    required String species,
    required String breed,
    required String gender,
    DateTime? dateOfBirth,
    double? weightKg,
    String healthStatus = 'Healthy',
  }) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw StateError('User not signed in');

    int calculatedAge = 0;
    if (dateOfBirth != null) {
      calculatedAge = DateTime.now().year - dateOfBirth.year;
      if (calculatedAge < 0) calculatedAge = 0;
    }

    final inserted = await supabase
        .from('pets')
        .insert({
          'owner_id': user.id,
          'name': name.trim(),
          'species': species.trim(),
          'breed': breed.trim(),
          'gender': gender,
          'age': calculatedAge,
          'date_of_birth': dateOfBirth?.toIso8601String().split('T').first,
          'weight_kg': weightKg,
          'health_status': healthStatus,
        })
        .select()
        .single();

    return Pet.fromMap(inserted);
  }

  Future<Pet> updatePet({
    required int petId,
    required String name,
    required String species,
    required String breed,
    required String gender,
    DateTime? dateOfBirth,
    double? weightKg,
    String healthStatus = 'Healthy',
  }) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw StateError('User not signed in');

    final payload = <String, dynamic>{
      'name': name.trim(),
      'species': species.trim(),
      'breed': breed.trim(),
      'gender': gender,
      'date_of_birth': dateOfBirth?.toIso8601String().split('T').first,
      'weight_kg': weightKg,
      'health_status': healthStatus,
    };
    if (dateOfBirth != null) {
      var calculatedAge = DateTime.now().year - dateOfBirth.year;
      if (calculatedAge < 0) calculatedAge = 0;
      payload['age'] = calculatedAge;
    }

    final updated = await supabase
        .from('pets')
        .update(payload)
        .eq('id', petId)
        .eq('owner_id', user.id)
        .select()
        .single();

    return Pet.fromMap(updated);
  }

  Future<void> deletePet(int petId) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw StateError('User not signed in');

    await supabase
        .from('pets')
        .delete()
        .eq('id', petId)
        .eq('owner_id', user.id);
  }

  Future<List<PetRecord>> getPetRecords(
    int petId, {
    String? recordType,
  }) async {
    var query = supabase.from('pet_records').select().eq('pet_id', petId);
    if (recordType != null) {
      query = query.eq('record_type', recordType);
    }
    final rows = await query.order('record_date', ascending: false);
    return rows.map<PetRecord>((e) => PetRecord.fromMap(e)).toList();
  }

  Future<PetRecord> addPetRecord({
    required int petId,
    required String recordType,
    required String title,
    String? notes,
    String? clinicName,
    String? fileName,
    required DateTime recordDate,
    DateTime? nextDueDate,
    String? documentUrl,
  }) async {
    final inserted = await supabase
        .from('pet_records')
        .insert({
          'pet_id': petId,
          'record_type': recordType,
          'title': title.trim(),
          'notes': notes?.trim(),
          'clinic_name': clinicName?.trim(),
          'file_name': fileName,
          'record_date': recordDate.toIso8601String().split('T').first,
          'next_due_date': nextDueDate?.toIso8601String().split('T').first,
          'document_url': documentUrl,
        })
        .select()
        .single();

    return PetRecord.fromMap(inserted);
  }

  Future<void> deletePetRecord(String recordId) async {
    await supabase.from('pet_records').delete().eq('id', recordId);
  }
}
