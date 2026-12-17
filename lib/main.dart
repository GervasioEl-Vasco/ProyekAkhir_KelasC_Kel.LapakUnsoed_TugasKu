import 'package:flutter/material.dart';
import 'anggota/zacky_makarim/tema_aplikasi.dart';
import 'anggota/talitha_novelia/tampilan_tugas.dart';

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
