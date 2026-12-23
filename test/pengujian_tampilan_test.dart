import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugasku/controllers/pengontrol_tugas.dart';
import 'package:tugasku/services/layanan_supabase.dart';
import 'package:tugasku/views/tampilan_tugas.dart';

void main() {
  testWidgets('menambah tugas dari tombol', (tester) async {
    // Suntikkan sumber data lokal agar pengujian tidak menyentuh Supabase.
    final pengontrol = PengontrolTugas(sumberData: SumberDataLokal());
    await tester.pumpWidget(
      MaterialApp(home: TampilanTugas(pengontrol: pengontrol)),
    );
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'Kerjakan laporan');
    await tester.tap(find.text('Tambah'));
    await tester.pump();
    await tester.pump();

    expect(find.text('Kerjakan laporan'), findsOneWidget);
  });
}
