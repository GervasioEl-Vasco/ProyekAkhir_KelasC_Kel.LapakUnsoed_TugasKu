import 'package:flutter/material.dart';
import 'theme/tema_aplikasi.dart';
import 'views/tampilan_tugas.dart';

void main() => runApp(const AplikasiTugas());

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
