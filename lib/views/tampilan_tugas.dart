import 'package:flutter/material.dart';
import '../controllers/pengontrol_tugas.dart';
import '../theme/tema_aplikasi.dart';

class TampilanTugas extends StatefulWidget {
  const TampilanTugas({super.key});

  @override
  State<TampilanTugas> createState() => _KeadaanTampilanTugas();
}

class _KeadaanTampilanTugas extends State<TampilanTugas> {
  final pengontrol = PengontrolTugas();
  final input = TextEditingController();

  @override
  void dispose() {
    input.dispose();
    pengontrol.dispose();
    super.dispose();
  }

  void _tambah() {
    setState(() => pengontrol.tambah(input.text));
    input.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TugasKu'),
        actions: [
          IconButton(
            tooltip: 'Hapus tugas selesai',
            onPressed: () => setState(pengontrol.hapusSelesai),
            icon: const Icon(Icons.delete_sweep_outlined),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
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
                            onChanged: (_) => setState(() => pengontrol.ubahStatus(indeks)),
                            secondary: IconButton(
                              tooltip: 'Hapus',
                              onPressed: () => setState(() => pengontrol.hapus(indeks)),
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
