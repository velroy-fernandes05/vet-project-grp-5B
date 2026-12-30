import '../core/supabase_config.dart';
import '../models/clinic.dart';

class ClinicService {
  static const List<String> weekDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  Future<List<Clinic>> getPlaces({
    String category = 'All',
    String query = '',
  }) async {
    var request = supabase.from('clinics').select();

    if (category != 'All') {
      request = request.eq('category', category);
    }

    final rows = await request.order('created_at', ascending: true);
    final list = rows.map<Clinic>((e) => Clinic.fromMap(e)).toList();

    final q = query.trim().toLowerCase();
    if (q.isEmpty) return list;

    return list.where((c) {
      return c.name.toLowerCase().contains(q) ||
          (c.address ?? '').toLowerCase().contains(q) ||
          (c.about ?? '').toLowerCase().contains(q);
    }).toList();
  }

  Future<List<Clinic>> getVetClinics() async {
    return getPlaces(category: 'Vets');
  }

  Future<Clinic?> getMyClinic() async {
    final user = supabase.auth.currentUser;
    if (user == null) return null;

    final row = await supabase
        .from('clinics')
        .select()
        .eq('owner_id', user.id)
        .maybeSingle();

    if (row != null) return Clinic.fromMap(row);

    final profile = await supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    final inserted = await supabase
        .from('clinics')
        .insert({
          'owner_id': user.id,
          'name': "${profile?['full_name'] ?? 'My'}'s Clinic",
          'category': 'Vets',
          'phone': profile?['phone'],
          'email': user.email,
          'address': profile?['location'] ?? 'Margao, Goa',
          'about': 'Compassionate veterinary care for pets in the community.',
        })
        .select()
        .single();

    final clinic = Clinic.fromMap(inserted);
    await saveClinicHours(
      clinic.id,
      weekDays
          .map(
            (day) => ClinicHour(
              clinicId: clinic.id,
              dayOfWeek: day,
              isOpen: day != 'Sunday',
              openTime: ClinicHour.parsePgTime('09:00:00'),
              closeTime: ClinicHour.parsePgTime('18:00:00'),
            ),
          )
          .toList(),
    );

    return clinic;
  }

  Future<Clinic> updateMyClinic({
    required String clinicId,
    required String name,
    required String phone,
    required String email,
    required String address,
    required String about,
    List<String>? photoUrls,
  }) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw StateError('Not signed in');

    final payload = <String, dynamic>{
      'name': name.trim(),
      'phone': phone.trim(),
      'email': email.trim(),
      'address': address.trim(),
      'about': about.trim(),
    };
    if (photoUrls != null) {
      payload['photo_urls'] = photoUrls;
    }

    final updated = await supabase
        .from('clinics')
        .update(payload)
        .eq('id', clinicId)
        .eq('owner_id', user.id)
        .select()
        .single();

    return Clinic.fromMap(updated);
  }

  Future<List<ClinicHour>> getClinicHours(String clinicId) async {
    final rows = await supabase
        .from('clinic_hours')
        .select()
        .eq('clinic_id', clinicId);

    final byDay = <String, ClinicHour>{};
    for (final row in rows) {
      final h = ClinicHour.fromMap(row);
      byDay[h.dayOfWeek] = h;
    }

    return weekDays.map((day) {
      return byDay[day] ??
          ClinicHour(
            clinicId: clinicId,
            dayOfWeek: day,
            isOpen: day != 'Sunday',
            openTime: ClinicHour.parsePgTime('09:00:00'),
            closeTime: ClinicHour.parsePgTime('18:00:00'),
          );
    }).toList();
  }

  Future<void> saveClinicHours(
    String clinicId,
    List<ClinicHour> hours,
  ) async {
    final rows = hours.map((h) {
      return {
        'clinic_id': clinicId,
        'day_of_week': h.dayOfWeek,
        'is_open': h.isOpen,
        'open_time': ClinicHour.toPgTime(h.openTime),
        'close_time': ClinicHour.toPgTime(h.closeTime),
      };
    }).toList();

    await supabase
        .from('clinic_hours')
        .upsert(rows, onConflict: 'clinic_id,day_of_week');
  }
}
