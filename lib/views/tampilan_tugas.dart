import 'package:flutter/material.dart';
import '../controllers/pengontrol_tugas.dart';
import '../theme/tema_aplikasi.dart';

class TampilanTugas extends StatefulWidget {
  const TampilanTugas({super.key, this.pengontrol});

  final PengontrolTugas? pengontrol;

  @override
  State<TampilanTugas> createState() => _KeadaanTampilanTugas();
}

class _KeadaanTampilanTugas extends State<TampilanTugas> {
  late final PengontrolTugas pengontrol;
  late final bool _kelolaSendiri;
  final input = TextEditingController();

  @override
  void initState() {
    super.initState();
    _kelolaSendiri = widget.pengontrol == null;
    pengontrol = widget.pengontrol ?? PengontrolTugas();
    pengontrol.addListener(_saatBerubah);
    pengontrol.muatUlang();
  }

  void _saatBerubah() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    pengontrol.removeListener(_saatBerubah);
    input.dispose();
    if (_kelolaSendiri) {
      pengontrol.dispose();
    }
    super.dispose();
  }

  Future<void> _tambah() async {
    final teks = input.text;
    input.clear();
    await pengontrol.tambah(teks);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TugasKu'),
        actions: [
          IconButton(
            tooltip: 'Muat ulang',
            onPressed: pengontrol.sedangMemuat ? null : pengontrol.muatUlang,
            icon: const Icon(Icons.refresh),
          ),
          IconButton(
            tooltip: 'Hapus tugas selesai',
            onPressed: pengontrol.hapusSelesai,
            icon: const Icon(Icons.delete_sweep_outlined),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (pengontrol.sedangMemuat)
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: LinearProgressIndicator(),
              ),
            if (pengontrol.pesanError != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: MaterialBanner(
                  content: Text(pengontrol.pesanError!),
                  actions: [
                    TextButton(
                      onPressed: () => setState(() => pengontrol.pesanError = null),
                      child: const Text('Tutup'),
                    ),
                  ],
                ),
              ),
            Row(children: [
              Expanded(
                child: TextField(
                  controller: input,
                  decoration: const InputDecoration(
                    labelText: 'Nama tugas',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _tambah(),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(onPressed: _tambah, child: const Text('Tambah')),
            ]),
            const SizedBox(height: 12),
            WidgetRingkasanTugas(
              selesai: pengontrol.jumlahSelesai,
              total: pengontrol.daftar.length,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: pengontrol.daftar.isEmpty
                  ? const Center(child: Text('Belum ada tugas'))
                  : ListView.builder(
                      itemCount: pengontrol.daftar.length,
                      itemBuilder: (context, indeks) {
                        final tugas = pengontrol.daftar[indeks];
                        return Card(
                          child: CheckboxListTile(
                            value: tugas.selesai,
                            title: Text(
                              tugas.nama,
                              style: TextStyle(
                                decoration: tugas.selesai
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            onChanged: (_) => pengontrol.ubahStatus(indeks),
                            secondary: IconButton(
                              tooltip: 'Hapus',
                              onPressed: () => pengontrol.hapus(indeks),
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
