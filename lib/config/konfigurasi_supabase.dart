/// Konfigurasi koneksi Supabase.
///
/// Anda dapat mengisi [supabaseUrl] dan [supabaseAnonKey] melalui:
/// `--dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...`
/// atau langsung mengisi nilai `defaultValue` di bawah ini.
/// Nilai bawaan saat ini menunjuk ke proyek Supabase TugasKu.
class KonfigurasiSupabase {
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://ordpmpgjrgoxhxuxjcfp.supabase.co',
  );

  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue:
        'sb_publishable_aJDF3ezCI3Ckuu6lRkPKpQ_gPsStiGZ',
  );

  static bool get sudahTerkonfigurasi =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
}
