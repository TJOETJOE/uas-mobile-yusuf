# 📱 Aplikasi Rating Film & Anime (Flutter)

Aplikasi mobile berbasis **Flutter** untuk menyimpan dan mengelola **rating film atau anime** secara lokal menggunakan **SQLite**.  
Tampilan aplikasi dengan model **grid cover** dan halaman detail.

---

## 🎯 Tujuan Aplikasi

- Mencatat film/anime yang sudah ditonton
- Memberikan rating bintang
- Menyimpan cover dan deskripsi
- Memudahkan pencarian data secara lokal
- Melatih penerapan **CRUD, SQLite, dan navigasi Flutter**

---

## ✨ Fitur Utama

### 📚 1. Tampilan Grid

- Data ditampilkan dalam bentuk **grid cover**
- Rasio poster proporsional (tidak terpotong)
- Scroll ringan dan responsif

### 🔍 2. Search Bar

- Mencari film/anime berdasarkan **judul**
- Search bersifat **realtime**
- Tidak mempengaruhi database (filter di memori)

### ➕ 3. Tambah Rating

- Input judul film/anime
- Pilih **cover image dari galeri**
- Input rating menggunakan **ikon bintang (1–5)**
- Tambahkan deskripsi / komentar
- Data disimpan ke **SQLite**

### 📄 4. Halaman Detail

- Menampilkan cover ukuran besar
- Menampilkan judul, rating, dan deskripsi
- Tap cover untuk **full screen + zoom**
- Aksi **edit** dan **delete**

### ✏️ 5. Edit Rating

- Mengubah judul, rating, dan deskripsi
- **Ganti cover image** menggunakan tombol kamera
- Cover lama tetap tampil jika tidak diganti

### 🖼️ 6. Full Screen Image

- Tap gambar untuk melihat cover secara penuh
- Mendukung **zoom & drag** (InteractiveViewer)
- Gambar tidak terpotong (BoxFit.contain)

### 🗑️ 7. Hapus Data

- Menghapus data langsung dari database
- Otomatis refresh tampilan

---

## 🗄️ Database (SQLite)

Struktur tabel `rating`:

| Kolom   | Tipe    | Keterangan           |
| ------- | ------- | -------------------- |
| id      | INTEGER | Primary Key          |
| name    | TEXT    | Judul film/anime     |
| score   | INTEGER | Rating (1–5)         |
| comment | TEXT    | Deskripsi / komentar |
| cover   | TEXT    | Path gambar cover    |

---

## 🧰 Teknologi yang Digunakan

- **Flutter**
- **Dart**
- **SQLite (sqflite)**
- **image_picker**
- **Material Design**

---

## 📂 Struktur Folder

lib/
├── database/
│   └── db_helper.dart
├── pages/
│   ├── home_page.dart
│   ├── add_page.dart
│   ├── edit_page.dart
│   └── detail_page.dart
└── main.dart


---

## 🚀 Cara Menjalankan Aplikasi

1. Pastikan Flutter dan Android SDK sudah terinstall
2. Hubungkan HP Android (USB Debugging aktif)
3. Jalankan perintah:

```bash
flutter pub get
flutter run


👨‍💻 Pengembang

Nama: Yusuf Geusan Mukhlas
Framework: Flutter
Tahun: 2026
```

