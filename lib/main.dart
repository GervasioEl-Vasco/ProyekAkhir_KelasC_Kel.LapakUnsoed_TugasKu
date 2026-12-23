import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'config/konfigurasi_supabase.dart';
import 'theme/tema_aplikasi.dart';
import 'views/tampilan_tugas.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (KonfigurasiSupabase.sudahTerkonfigurasi) {
    await Supabase.initialize(
      url: KonfigurasiSupabase.supabaseUrl,
      publishableKey: KonfigurasiSupabase.supabaseAnonKey,
    );
  }
  runApp(const AplikasiTugas());
}

class AplikasiTugas extends StatelessWidget {
  const AplikasiTugas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TugasKu',
      debugShowCheckedModeBanner: false,
      theme: temaTugasKu(),
      home: const TampilanTugas(),
    );
  }
}
