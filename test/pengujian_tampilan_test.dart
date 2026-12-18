import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugasku/views/tampilan_tugas.dart';

void main() {
  testWidgets('menambah tugas dari tombol', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: TampilanTugas()));
    await tester.enterText(find.byType(TextField), 'Kerjakan laporan');
    await tester.tap(find.text('Tambah'));
    await tester.pump();

    expect(find.text('Kerjakan laporan'), findsOneWidget);
  });
}
