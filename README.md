# ProyekAkhir_KelasC_Kel.LapakUnsoed_TugasKu

Aplikasi daftar tugas harian sederhana berbasis Flutter dengan penyimpanan cloud Supabase.

## Identitas Kelompok — LapakSoed (Kelas C)

| No | Nama | NIM | Peran |
|---:|---|---|---|
| 1 | Khoiri Faldi Marwan Hakim | H1D024105 | Model, pengontrol tugas, dan unit test |
| 2 | Zacky Makarim | H1D024121 | Inisialisasi aplikasi, tema, dan widget ringkasan |
| 3 | Talitha Novelia Salsabila | H1D024122 | Tampilan, interaksi pengguna, dan widget test |

## Deskripsi

TugasKu adalah aplikasi to-do list satu layar: pengguna mengetik nama tugas,
menekan tombol **Tambah** (atau Enter), menandai tugas selesai lewat checkbox
(teks otomatis tercoret), menghapus tugas satuan, atau menghapus seluruh tugas
yang sudah selesai sekaligus. Kartu ringkasan di atas daftar selalu menampilkan
progres `X dari Y tugas selesai`.

Arsitektur kode mengikuti pola MVC modular:

```
lib/
├── main.dart                          # Entry point + Supabase.initialize
├── config/konfigurasi_supabase.dart   # URL & publishable key (dart-define)
├── models/model_tugas.dart            # Entitas tugas
├── controllers/pengontrol_tugas.dart  # State (ChangeNotifier)
├── services/layanan_supabase.dart     # CRUD Supabase + mode offline berkas JSON
├── theme/tema_aplikasi.dart           # Tema Material 3 & widget ringkasan
└── views/tampilan_tugas.dart          # Halaman utama
```

## Screenshot

| Halaman utama kosong | Daftar tugas | Tugas selesai |
|---|---|---|
| ![Halaman utama kosong](screenshots/kosong.png) | ![Daftar tugas](screenshots/daftar.png) | ![Tugas selesai](screenshots/selesai.png) |

Poster aplikasi: [LAPORAN/assets/poster_tugasku.png](LAPORAN/assets/poster_tugasku.png)

## Fitur

- Menambah tugas (masukan kosong/berisi spasi diabaikan)
- Menandai tugas selesai / batal selesai (checkbox + coretan)
- Menghapus satu tugas
- Menghapus semua tugas yang sudah selesai
- Menampilkan jumlah tugas selesai secara real-time
- Penyimpanan cloud Supabase (data tetap ada setelah aplikasi ditutup)
- Mode offline persisten: data disimpan ke berkas JSON di perangkat
  (`--dart-define=PAKAI_SUPABASE=false`) — tetap ada tanpa internet
- Indikator muat, banner galat, dan tombol muat ulang

## Cara Menjalankan

```bash
flutter pub get
flutter run
flutter test          # 5 pengujian otomatis
flutter analyze       # 0 isu
```

Koneksi Supabase sudah disetel sebagai nilai bawaan aplikasi. Untuk menjalankan
mode offline penuh (tanpa internet, data tersimpan di berkas JSON perangkat):

```bash
flutter run --dart-define=PAKAI_SUPABASE=false
```

Untuk memakai proyek Supabase lain:

```bash
flutter run \
  --dart-define=SUPABASE_URL=https://PROJECT.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=sb_publishable_...
```

Sebelum menjalankan aplikasi, jalankan seluruh isi `supabase/schema.sql` di
Supabase SQL Editor (membuat tabel `tugas`, RLS, dan kebijakan akses). Jalankan
ulang SQL ini jika aplikasi menampilkan `permission denied for table tugas`
atau kode `42501`.

## Tautan

- **Video demo (YouTube, 24 menit):** [Tugas Akhir Pemmob - Kelompok LapakSoed](https://youtu.be/47dNMo5aVPw)
- **Laporan proyek:** `LAPORAN/LAPORAN_PROJECT_PEMROGRAMAN_MOBILE.pdf`
