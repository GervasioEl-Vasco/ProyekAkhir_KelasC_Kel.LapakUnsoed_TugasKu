import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/model_tugas.dart';

/// Kontrak sumber data tugas agar logika pengontrol terpisah dari backend
/// dan mudah diuji secara lokal maupun dengan Supabase.
abstract class SumberDataTugas {
  Future<List<ModelTugas>> ambilSemua();
  Future<ModelTugas> tambah(String nama);
  Future<void> ubahStatus(String id, bool selesai);
  Future<void> hapus(String id);
  Future<void> hapusSelesai();
}

/// Implementasi CRUD ke tabel `tugas` di Supabase.
class LayananSupabase implements SumberDataTugas {
  LayananSupabase({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;
  static const _tabel = 'tugas';

  @override
  Future<List<ModelTugas>> ambilSemua() async {
    final data = await _client
        .from(_tabel)
        .select()
        .order('created_at', ascending: true);
    return (data as List)
        .map((e) => ModelTugas.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  @override
  Future<ModelTugas> tambah(String nama) async {
    final data = await _client
        .from(_tabel)
        .insert({'nama': nama, 'selesai': false})
        .select()
        .single();
    return ModelTugas.fromMap(Map<String, dynamic>.from(data));
  }

  @override
  Future<void> ubahStatus(String id, bool selesai) async {
    await _client.from(_tabel).update({'selesai': selesai}).eq('id', id);
  }

  @override
  Future<void> hapus(String id) async {
    await _client.from(_tabel).delete().eq('id', id);
  }

  @override
  Future<void> hapusSelesai() async {
    await _client.from(_tabel).delete().eq('selesai', true);
  }
}

/// Kerangka sumber data berbasis daftar di memori: seluruh operasi CRUD
/// sudah selesai di sini; subclass hanya mengisi dua "colokan":
/// [_siapkan] (menyiapkan isi daftar) dan [_simpan] (mencatat perubahan).
/// - SumberDataLokal: keduanya no-op -> in-memory khusus pengujian.
/// - SumberDataFile : baca/tulis berkas JSON -> mode offline persisten.
abstract class _SumberDaftar implements SumberDataTugas {
  final List<ModelTugas> _items = [];

  Future<void> _siapkan() async {}
  Future<void> _simpan() async {}

  @override
  Future<List<ModelTugas>> ambilSemua() async {
    await _siapkan();
    return List<ModelTugas>.from(_items);
  }

  @override
  Future<ModelTugas> tambah(String nama) async {
    await _siapkan();
    final tugas = ModelTugas(
      nama,
      id: 'lokal-${DateTime.now().microsecondsSinceEpoch}',
      dibuatPada: DateTime.now(),
    );
    _items.add(tugas);
    await _simpan();
    return tugas;
  }

  @override
  Future<void> ubahStatus(String id, bool selesai) async {
    await _siapkan();
    final i = _items.indexWhere((t) => t.id == id);
    if (i != -1) {
      _items[i].selesai = selesai;
      await _simpan();
    }
  }

  Future<void> _hapusSesuai(bool Function(ModelTugas) tes) async {
    await _siapkan();
    final n = _items.length;
    _items.removeWhere(tes);
    if (_items.length != n) await _simpan();
  }

  @override
  Future<void> hapus(String id) => _hapusSesuai((t) => t.id == id);

  @override
  Future<void> hapusSelesai() => _hapusSesuai((t) => t.selesai);
}

/// Mode offline persisten: daftar disimpan sebagai berkas JSON
/// (tugasku_data.json) di direktori dokumen perangkat (path_provider),
/// sehingga tetap ada setelah aplikasi ditutup — tanpa internet.
/// Dipilih ketika PAKAI_SUPABASE=false.
class SumberDataFile extends _SumberDaftar {
  bool _terbaca = false;
  String? _lokasi;

  Future<String> get _berkas async => _lokasi ??=
      '${(await getApplicationDocumentsDirectory()).path}/tugasku_data.json';

  @override
  Future<void> _siapkan() async {
    if (_terbaca) return;
    _terbaca = true;
    try {
      final data =
          jsonDecode(await File(await _berkas).readAsString()) as List;
      _items.addAll(data
          .map((e) => ModelTugas.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList());
    } catch (_) {
      // Berkas belum ada / rusak -> mulai dari daftar kosong.
    }
  }

  @override
  Future<void> _simpan() async {
    final isi = jsonEncode(_items.map((t) => t.toMap()).toList());
    await File(await _berkas).writeAsString(isi);
  }
}

/// Penyimpanan in-memory ringan khusus pengujian: data hilang saat objek
/// dibuang, tanpa menyentuh berkas maupun jaringan.
class SumberDataLokal extends _SumberDaftar {}
