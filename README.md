# TugasKu

Aplikasi daftar tugas sederhana berbasis Flutter.

## Fitur
- Menambah tugas
- Menandai tugas selesai
- Menghapus satu tugas
- Menghapus semua tugas yang sudah selesai
- Menampilkan jumlah tugas selesai

## Struktur anggota
- Khoiri Faldi Marwan Hakim: model dan pengontrol tugas
- Zacky Makarim: inisialisasi aplikasi, tema, dan widget ringkasan
- Talitha Novelia Salsabila: tampilan dan interaksi pengguna

## Poster Aplikasi
![Poster Aplikasi TugasKu](LAPORAN/assets/poster_tugasku.png)

## Menjalankan
```bash
flutter pub get
flutter run
flutter test
```

## Supabase
URL dan publishable key Supabase sudah disetel sebagai nilai bawaan aplikasi.
Untuk menggantinya saat menjalankan aplikasi, gunakan:
```bash
flutter run --dart-define=SUPABASE_URL=https://PROJECT.supabase.co --dart-define=SUPABASE_ANON_KEY=sb_publishable_...
```
Jalankan seluruh isi `supabase/schema.sql` di Supabase SQL Editor sebelum menggunakan aplikasi. Pastikan SQL ini dijalankan ulang jika aplikasi menampilkan `permission denied for table tugas` atau kode `42501`.

Perintah Supabase yang paling penting adalah:
```sql
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete on table public.tugas to anon, authenticated;
```
# ProyekAkhir_KelasC_Kel.LapakUnsoed_TugasKu
