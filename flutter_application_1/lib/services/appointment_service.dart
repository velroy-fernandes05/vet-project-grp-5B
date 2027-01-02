import '../core/supabase_config.dart';
import '../models/appointment.dart';

class AppointmentService {
  Future<Appointment> createAppointment({
    required int petId,
    required String clinicId,
    required DateTime appointmentDate,
    required String appointmentTimePg,
    required String reason,
  }) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw StateError('Not signed in');

    final inserted = await supabase
        .from('appointments')
        .insert({
          'pet_id': petId,
          'owner_id': user.id,
          'clinic_id': clinicId,
          'appointment_date': appointmentDate.toIso8601String().split('T').first,
          'appointment_time': appointmentTimePg,
          'reason': reason.trim(),
          'status': 'Pending',
        })
        .select('*, pets(name, breed), clinics(name, address)')
        .single();

    return Appointment.fromMap(inserted);
  }

  Future<List<Appointment>> getOwnerAppointments() async {
    final user = supabase.auth.currentUser;
    if (user == null) return [];

    final rows = await supabase
        .from('appointments')
        .select('*, pets(name, breed), clinics(name, address)')
        .eq('owner_id', user.id)
        .order('appointment_date', ascending: true)
        .order('appointment_time', ascending: true);

    return rows.map<Appointment>((e) => Appointment.fromMap(e)).toList();
  }

  Future<Appointment?> getNextOwnerAppointment() async {
    final user = supabase.auth.currentUser;
    if (user == null) return null;

    final today = DateTime.now().toIso8601String().split('T').first;
    final rows = await supabase
        .from('appointments')
        .select('*, pets(name, breed), clinics(name, address)')
        .eq('owner_id', user.id)
        .gte('appointment_date', today)
        .inFilter('status', ['Pending', 'Accepted'])
        .order('appointment_date', ascending: true)
        .order('appointment_time', ascending: true)
        .limit(1);

    if (rows.isEmpty) return null;
    return Appointment.fromMap(rows.first);
  }

  Future<List<Appointment>> getClinicAppointments(String clinicId) async {
    final rows = await supabase
        .from('appointments')
        .select('*, pets(name, breed), profiles(full_name), clinics(name, address)')
        .eq('clinic_id', clinicId)
        .order('appointment_date', ascending: true)
        .order('appointment_time', ascending: true);

    return rows.map<Appointment>((e) => Appointment.fromMap(e)).toList();
  }

  Future<void> updateAppointmentStatus({
    required String appointmentId,
    required String status,
  }) async {
    await supabase
        .from('appointments')
        .update({'status': status})
        .eq('id', appointmentId);
  }

  Future<void> cancelOwnerAppointment(String appointmentId) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw StateError('Not signed in');

    await supabase
        .from('appointments')
        .update({'status': 'Cancelled'})
        .eq('id', appointmentId)
        .eq('owner_id', user.id);
  }

  Future<void> deleteOutdatedAppointment(String appointmentId) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw StateError('Not signed in');

    await supabase
        .from('appointments')
        .delete()
        .eq('id', appointmentId)
        .eq('owner_id', user.id);
  }
}
