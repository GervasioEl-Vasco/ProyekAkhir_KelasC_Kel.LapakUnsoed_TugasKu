import 'package:flutter/foundation.dart';
import '../models/model_tugas.dart';

class PengontrolTugas extends ChangeNotifier {
  final List<ModelTugas> daftar = [];

  void tambah(String nama) {
    if (nama.trim().isEmpty) return;
    daftar.add(ModelTugas(nama.trim()));
    notifyListeners();
  }

  void ubahStatus(int indeks) {
    daftar[indeks].selesai = !daftar[indeks].selesai;
    notifyListeners();
  }

  void hapus(int indeks) {
    daftar.removeAt(indeks);
    notifyListeners();
  }

  void hapusSelesai() {
    daftar.removeWhere((tugas) => tugas.selesai);
    notifyListeners();
  }

  int get jumlahSelesai => daftar.where((tugas) => tugas.selesai).length;
}
