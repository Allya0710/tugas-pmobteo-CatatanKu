# CatatanKu

Aplikasi catatan pribadi berbasis Flutter — Individual Project Mata Kuliah
Pemrograman Mobile.

## Fitur
- Tambah, lihat, edit, dan hapus catatan (CRUD penuh)
- Kategori catatan (Kuliah, Penting, Pribadi, Lainnya)
- Pin/sematkan catatan penting ke atas
- Pencarian catatan berdasarkan judul/isi
- Penyimpanan lokal permanen menggunakan SQLite (sqflite)
- Validasi form saat menambah/mengedit catatan
- Mendukung tampilan Light & Dark mode otomatis

## Cara Menjalankan
```bash
flutter pub get
flutter run
```

## Struktur Folder
```
lib/
 ├── main.dart
 ├── models/
 │    └── note.dart
 ├── db/
 │    └── database_helper.dart
 ├── screens/
 │    ├── home_screen.dart
 │    ├── add_edit_note_screen.dart
 │    └── note_detail_screen.dart
 └── widgets/
      └── note_card.dart
```

## Penulis
Fitria Zahra Allya Nissa — NIM 187241070
