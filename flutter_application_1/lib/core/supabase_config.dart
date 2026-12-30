import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseConfig {
  static const String url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://auslwvpzpqyodqpsqtdn.supabase.co',
  );

  static const String publishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
    defaultValue: 'sb_publishable_6hrEuPy3g_lUO6gXx3HIXw_tq3V68uX',
  );
}

SupabaseClient get supabase => Supabase.instance.client;
