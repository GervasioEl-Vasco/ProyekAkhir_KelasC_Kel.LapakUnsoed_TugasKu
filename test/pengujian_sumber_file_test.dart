import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tugasku/services/layanan_supabase.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory direktoriSementara;

  setUp(() async {
    // Path provider dipalsukan menunjuk ke direktori sementara agar test
    // tidak menyentuh berkas asli perangkat.
    direktoriSementara =
        await Directory.systemTemp.createTemp('tugasku_test');
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
      return direktoriSementara.path;
    });
  });

  tearDown(() async {
    await direktoriSementara.delete(recursive: true);
  });

  test('mode offline: data bertahan setelah aplikasi ditutup dan dibuka lagi',
      () async {
    // "Sesi pertama": tambah dua tugas lalu objek dibuang (app ditutup).
    final sesi1 = SumberDataFile();
    final a = await sesi1.tambah('Belajar Flutter');
    await sesi1.tambah('Kerjakan laporan');
    await sesi1.ubahStatus(a.id!, true);

    // "Sesi kedua": objek baru (state memori kosong) membaca dari berkas.
    final sesi2 = SumberDataFile();
    final hasil = await sesi2.ambilSemua();

    expect(hasil.length, 2);
    expect(hasil.first.nama, 'Belajar Flutter');
    expect(hasil.first.selesai, true);
    expect(hasil.last.nama, 'Kerjakan laporan');
    expect(hasil.last.selesai, false);
  });

  test('mode offline: hapus selesai hanya menghapus tugas bercentang',
      () async {
    final sumber = SumberDataFile();
    final a = await sumber.tambah('Sudah selesai');
    final b = await sumber.tambah('Belum selesai');
    await sumber.ubahStatus(a.id!, true);

    await sumber.hapusSelesai();

    final sisa = await SumberDataFile().ambilSemua();
    expect(sisa.length, 1);
    expect(sisa.single.nama, 'Belum selesai');
    expect(b.id, isNotNull);
  });
}
