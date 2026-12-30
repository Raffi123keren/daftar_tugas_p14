# Daftar Tugas (daftar_tugas_p14)

Aplikasi manajemen daftar tugas berbasis Flutter dengan pengelolaan state menggunakan Riverpod.

## Fitur Utama
- Daftar tugas dengan tampilan kartu (task_card.dart) dan judul bagian (section_title.dart)
- Pencarian tugas (panel_pencarian.dart)
- Filter status tugas (Semua, Belum selesai, Selesai)
- Panel ringkasan dan indikator progres tugas (panel_ringkasan.dart & progress_header.dart)
- Form tambah tugas dengan pilihan tingkat prioritas (Rendah, Sedang, Tinggi) melalui priority_badge.dart
- Pengujian otomatis untuk regresi, tenggat waktu, dan efisiensi build widget

## Struktur Arsitektur
Menggunakan pendekatan feature-first dengan state management *Riverpod* (ProviderScope):

- lib/main.dart — Titik masuk aplikasi
- lib/app.dart — Konfigurasi utama MyApp
- lib/features/tugas/presentation/widgets/ — Komponen UI fitur tugas (panel_pencarian.dart, panel_ringkasan.dart, priority_badge.dart, progress_header.dart, section_title.dart, task_card.dart)
- test/ — Pengujian otomatis (data_uji.dart, regresi_test.dart, tenggat_test.dart, ukur_build_test.dart)

## Tangkapan Layar (Screenshot)
- Halaman Utama: [screenshots/home.jpg]
- Filter Selesai: [screenshots/selesai.jpg]
- Tambah Tugas: [screenshots/tambah.jpg]

## Panduan Instalasi & Menjalankan Proyek
1. Pastikan Flutter SDK sudah terpasang (flutter --version).
2. Masuk ke folder proyek:
   bash
   cd daftar_tugas_p14
   
3. Unduh semua dependensi:
   bash
   flutter pub get
   
4. Jalankan pengecekan kode dan pengujian:
   bash
   flutter analyze
   flutter test
   
5. Jalankan aplikasi atau buat paket rilis Android:
   - Mode Debug: flutter run
   - Build APK (Release): flutter build apk --release
   - Build AAB (Release): flutter build appbundle --release