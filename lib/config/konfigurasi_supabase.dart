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

  /// Saklar mode aplikasi: `true` = Supabase (cloud), `false` = offline
  /// dengan penyimpanan berkas JSON persisten di perangkat.
  /// Diatur lewat: --dart-define=PAKAI_SUPABASE=false
  static bool get pakaiSupabase =>
      const bool.fromEnvironment('PAKAI_SUPABASE', defaultValue: true) &&
      sudahTerkonfigurasi;
}
