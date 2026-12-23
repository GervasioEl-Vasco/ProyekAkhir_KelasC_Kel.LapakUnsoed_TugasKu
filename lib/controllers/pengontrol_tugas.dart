import 'package:flutter/foundation.dart';
import '../config/konfigurasi_supabase.dart';
import '../models/model_tugas.dart';
import '../services/layanan_supabase.dart';

class PengontrolTugas extends ChangeNotifier {
  PengontrolTugas({SumberDataTugas? sumberData})
      : _sumberData = sumberData ??
            (KonfigurasiSupabase.pakaiSupabase
                ? LayananSupabase()
                : SumberDataFile());

  final SumberDataTugas _sumberData;
  final List<ModelTugas> daftar = [];

  bool sedangMemuat = false;
  String? pesanError;

  bool get memakaiSupabase => _sumberData is LayananSupabase;

  /// True ketika aplikasi berjalan dalam mode offline persisten
  /// (sumber data berkas JSON lokal, tanpa Supabase).
  bool get modeOffline => _sumberData is SumberDataFile;

  Future<void> muatUlang() async {
    sedangMemuat = true;
    pesanError = null;
    notifyListeners();
    try {
      final hasil = await _sumberData.ambilSemua();
      daftar
        ..clear()
        ..addAll(hasil);
    } catch (e) {
      final teks = e.toString();
      if (teks.contains('42501') || teks.contains('permission denied')) {
        pesanError =
            'Gagal memuat tugas: akses tabel Supabase ditolak. Jalankan supabase/schema.sql terbaru di Supabase SQL Editor.';
      } else {
        pesanError = 'Gagal memuat tugas: $e';
      }
    } finally {
      sedangMemuat = false;
      notifyListeners();
    }
  }

  Future<void> tambah(String nama) async {
    final bersih = nama.trim();
    if (bersih.isEmpty) return;

    pesanError = null;
    try {
      final tugasBaru = await _sumberData.tambah(bersih);
      daftar.add(tugasBaru);
    } catch (e) {
      pesanError = 'Gagal menambah tugas: $e';
    }
    notifyListeners();
  }

  Future<void> ubahStatus(int indeks) async {
    if (indeks < 0 || indeks >= daftar.length) return;
    final tugas = daftar[indeks];
    final statusBaru = !tugas.selesai;

    tugas.selesai = statusBaru;
    pesanError = null;
    notifyListeners();

    if (tugas.id != null) {
      try {
        await _sumberData.ubahStatus(tugas.id!, statusBaru);
      } catch (e) {
        tugas.selesai = !statusBaru;
        pesanError = 'Gagal memperbarui status: $e';
        notifyListeners();
      }
    }
  }

  Future<void> hapus(int indeks) async {
    if (indeks < 0 || indeks >= daftar.length) return;
    final tugas = daftar.removeAt(indeks);
    pesanError = null;
    notifyListeners();

    if (tugas.id != null) {
      try {
        await _sumberData.hapus(tugas.id!);
      } catch (e) {
        daftar.insert(indeks, tugas);
        pesanError = 'Gagal menghapus tugas: $e';
        notifyListeners();
      }
    }
  }

  Future<void> hapusSelesai() async {
    final cadangan = List<ModelTugas>.from(daftar);
    daftar.removeWhere((tugas) => tugas.selesai);
    pesanError = null;
    notifyListeners();

    try {
      await _sumberData.hapusSelesai();
    } catch (e) {
      daftar
        ..clear()
        ..addAll(cadangan);
      pesanError = 'Gagal menghapus tugas selesai: $e';
      notifyListeners();
    }
  }

  int get jumlahSelesai => daftar.where((tugas) => tugas.selesai).length;
}
