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
  static const String _tabel = 'tugas';

  @override
  Future<List<ModelTugas>> ambilSemua() async {
    final data = await _client
        .from(_tabel)
        .select()
        .order('created_at', ascending: true);
    return (data as List<dynamic>)
        .map((item) => ModelTugas.fromMap(Map<String, dynamic>.from(item as Map)))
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

/// Fallback penyimpanan di memori lokal jika Supabase belum dikonfigurasi
/// atau saat menjalankan pengujian unit/widget.
class SumberDataLokal implements SumberDataTugas {
  final List<ModelTugas> _items = [];
  int _counter = 0;

  @override
  Future<List<ModelTugas>> ambilSemua() async {
    return List<ModelTugas>.from(_items);
  }

  @override
  Future<ModelTugas> tambah(String nama) async {
    _counter++;
    final tugas = ModelTugas(
      nama,
      id: 'lokal-$_counter',
      selesai: false,
      dibuatPada: DateTime.now(),
    );
    _items.add(tugas);
    return tugas;
  }

  @override
  Future<void> ubahStatus(String id, bool selesai) async {
    final idx = _items.indexWhere((t) => t.id == id);
    if (idx != -1) {
      _items[idx].selesai = selesai;
    }
  }

  @override
  Future<void> hapus(String id) async {
    _items.removeWhere((t) => t.id == id);
  }

  @override
  Future<void> hapusSelesai() async {
    _items.removeWhere((t) => t.selesai);
  }
}
