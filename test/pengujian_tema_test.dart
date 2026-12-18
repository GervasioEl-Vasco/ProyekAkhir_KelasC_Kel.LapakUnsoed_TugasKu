import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugasku/theme/tema_aplikasi.dart';

void main() {
  testWidgets('tema dan ringkasan tugas ditampilkan', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: temaTugasKu(),
      home: const Scaffold(
        body: WidgetRingkasanTugas(selesai: 2, total: 5),
      ),
    ));

    expect(find.text('2 dari 5 tugas selesai'), findsOneWidget);
  });
}
