import 'package:flutter_test/flutter_test.dart';
import 'package:tugasku/anggota/khoiri_faldi_marwan_hakim/pengontrol_tugas.dart';

void main() {
  test('menambah, menyelesaikan, dan menghapus tugas', () {
    final pengontrol = PengontrolTugas();
    pengontrol.tambah('Belajar Flutter');
    expect(pengontrol.daftar.length, 1);

    pengontrol.ubahStatus(0);
    expect(pengontrol.jumlahSelesai, 1);

    pengontrol.hapusSelesai();
    expect(pengontrol.daftar, isEmpty);
  });
}
