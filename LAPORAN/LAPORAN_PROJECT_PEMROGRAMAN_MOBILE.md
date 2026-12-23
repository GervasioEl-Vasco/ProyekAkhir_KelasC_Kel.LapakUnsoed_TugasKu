# LAPORAN PROJECT PEMROGRAMAN MOBILE

## TugasKu — Aplikasi Daftar Tugas Sederhana (Flutter + Supabase)

**Mata Kuliah:** Pemrograman Mobile
**Kelompok:** LapakSoed (Kelas C)

## 1. Identitas Kelompok

| No | Nama | NIM | Peran |
|---:|---|---|---|
| 1 | Khoiri Faldi Marwan Hakim | H1D024105 | Model dan pengontrol tugas, integrasi Supabase |
| 2 | Zacky Makarim | H1D024121 | Inisialisasi aplikasi, tema, dan widget ringkasan |
| 3 | Talitha Novelia | H1D024122 | Tampilan dan interaksi pengguna |

## 2. Ringkasan
TugasKu adalah aplikasi daftar tugas sederhana untuk menambah, menyelesaikan,
dan menghapus tugas. Data tersimpan pada tabel `tugas` di Supabase sehingga
tetap ada setelah aplikasi ditutup; tersedia mode offline persisten
(`--dart-define=PAKAI_SUPABASE=false`) yang menyimpan data ke berkas JSON di
perangkat, serta penyimpanan in-memory khusus untuk pengujian.

## 3. Pembagian Coding
| Anggota | File | Fungsi |
|---|---|---|
| Khoiri | `models/model_tugas.dart`, `controllers/pengontrol_tugas.dart`, `services/layanan_supabase.dart`, `config/konfigurasi_supabase.dart` | Data, logika tugas, dan CRUD Supabase |
| Zacky | `lib/main.dart`, `theme/tema_aplikasi.dart` | Entry point (Supabase.initialize), tema, dan ringkasan |
| Talitha | `views/tampilan_tugas.dart` | Form dan tampilan pengguna |

## 4. Pengujian
Pengujian dijalankan dengan `flutter test` dan `flutter analyze`. **Hasil:
5 pengujian berhasil dan tidak ada masalah analisis.**

## 5. Berkas
- Laporan lengkap: `LAPORAN_PROJECT_PEMROGRAMAN_MOBILE.pdf` / `.docx`
- Poster A3: `assets/poster_tugasku.png`
- Skema basis data: `../supabase/schema.sql`
