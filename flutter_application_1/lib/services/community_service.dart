import '../core/supabase_config.dart';
import '../models/lost_found_report.dart';

class CommunityService {
  Future<List<LostFoundReport>> getReports({String filter = 'Nearby'}) async {
    var query = supabase
        .from('lost_found_reports')
        .select()
        .eq('status', 'Active');

    if (filter == 'Lost' || filter == 'Found') {
      query = query.eq('report_type', filter);
    }

    final rows = await query.order('created_at', ascending: false);
    return rows.map<LostFoundReport>((e) => LostFoundReport.fromMap(e)).toList();
  }

  Future<List<LostFoundReport>> getMyReports() async {
    final user = supabase.auth.currentUser;
    if (user == null) return [];

    final rows = await supabase
        .from('lost_found_reports')
        .select()
        .eq('reporter_id', user.id)
        .order('created_at', ascending: false);

    return rows.map<LostFoundReport>((e) => LostFoundReport.fromMap(e)).toList();
  }

  Future<LostFoundReport> createReport({
    required String reportType,
    required String animalType,
    required String description,
    required String location,
    required String contactNumber,
    String? photoUrl,
  }) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw StateError('Not signed in');

    final inserted = await supabase
        .from('lost_found_reports')
        .insert({
          'reporter_id': user.id,
          'report_type': reportType,
          'animal_type': animalType.trim(),
          'description': description.trim(),
          'location': location.trim(),
          'contact_number': contactNumber.trim(),
          'photo_url': photoUrl,
          'status': 'Active',
        })
        .select()
        .single();

    return LostFoundReport.fromMap(inserted);
  }

  Future<void> markResolved(String reportId) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw StateError('Not signed in');

    await supabase
        .from('lost_found_reports')
        .update({'status': 'Resolved'})
        .eq('id', reportId)
        .eq('reporter_id', user.id);
  }

  Future<void> deleteReport(String reportId) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw StateError('Not signed in');

    await supabase
        .from('lost_found_reports')
        .delete()
        .eq('id', reportId)
        .eq('reporter_id', user.id);
  }
}
