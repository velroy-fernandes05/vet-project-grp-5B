import 'package:supabase_flutter/supabase_flutter.dart';
import '../core/supabase_config.dart';
import '../models/app_profile.dart';

class AuthService {
  Future<AuthResponse> signUp({
    required String role,
    required String fullName,
    required String email,
    required String phone,
    required String password,
  }) async {
    return supabase.auth.signUp(
      email: email.trim(),
      password: password,
      data: {
        'role': role,
        'full_name': fullName.trim(),
        'phone': phone.trim(),
      },
    );
  }

  Future<AppProfile?> signIn({
    required String email,
    required String password,
  }) async {
    final res = await supabase.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
    if (res.user == null) return null;
    return getCurrentProfile();
  }

  Future<void> sendPasswordReset(String email) async {
    await supabase.auth.resetPasswordForEmail(email.trim());
  }

  Future<void> signOut() async {
    await supabase.auth.signOut();
  }

  Future<AppProfile?> getCurrentProfile() async {
    final user = supabase.auth.currentUser;
    if (user == null) return null;

    final row = await supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    if (row != null) {
      return AppProfile.fromMap(row);
    }

    final meta = user.userMetadata ?? {};
    final fallback = {
      'id': user.id,
      'role': (meta['role'] as String?) ?? 'pet_owner',
      'full_name': (meta['full_name'] as String?) ?? 'User',
      'email': user.email ?? '',
      'phone': meta['phone'] as String?,
    };
    final inserted = await supabase
        .from('profiles')
        .upsert(fallback)
        .select()
        .single();
    return AppProfile.fromMap(inserted);
  }

  Future<AppProfile> updateProfile({
    required String fullName,
    required String phone,
    required String location,
  }) async {
    final user = supabase.auth.currentUser;
    if (user == null) {
      throw const AuthException('Not signed in');
    }

    final updated = await supabase
        .from('profiles')
        .update({
          'full_name': fullName.trim(),
          'phone': phone.trim(),
          'location': location.trim(),
        })
        .eq('id', user.id)
        .select()
        .single();

    return AppProfile.fromMap(updated);
  }

  Future<void> updateNotificationPreferences(
    Map<String, bool> preferences,
  ) async {
    final user = supabase.auth.currentUser;
    if (user == null) throw const AuthException('Not signed in');

    await supabase
        .from('profiles')
        .update({'notification_preferences': preferences})
        .eq('id', user.id);
  }
}
