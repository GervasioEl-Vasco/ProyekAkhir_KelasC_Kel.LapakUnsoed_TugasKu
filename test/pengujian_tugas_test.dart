import 'package:flutter_test/flutter_test.dart';
import 'package:tugasku/controllers/pengontrol_tugas.dart';
import 'package:tugasku/services/layanan_supabase.dart';

void main() {
  test('menambah, menyelesaikan, dan menghapus tugas', () async {
    final pengontrol = PengontrolTugas(sumberData: SumberDataLokal());
    await pengontrol.tambah('Belajar Flutter');
    expect(pengontrol.daftar.length, 1);
    expect(pengontrol.daftar.first.id, isNotNull);

    await pengontrol.ubahStatus(0);
    expect(pengontrol.jumlahSelesai, 1);

    await pengontrol.hapusSelesai();
    expect(pengontrol.daftar, isEmpty);
  });
}
