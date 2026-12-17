# Eksplorasi Musik (UAS Pemrograman Mobile)

Aplikasi mobile berbasis Flutter untuk mencari lagu, artis, dan album menggunakan iTunes Search API. Project ini merupakan pengembangan dari aplikasi UTS dengan tambahan Halaman Album, menu Drawer, dan halaman Tentang Aplikasi.

- Nama: Farah Aufa Huwaidah
- NIM: 240605110197
- Kelas: C
- Jurusan Teknik Informatika, UIN Maulana Malik Ibrahim Malang

## Deskripsi Singkat

"Eksplorasi Musik" memungkinkan pengguna mencari lagu berdasarkan judul atau nama artis, melihat detail lagu, memutar sampel audio 30 detik, dan (baru di UAS) melihat seluruh daftar lagu dalam album yang sama.

## Fitur Utama (dari UTS)

1. Pencarian lagu atau artis secara dinamis.
2. Daftar hasil pencarian (judul, artis, album, sampul).
3. Halaman Detail dengan pemutar audio preview 30 detik (play/pause).
4. Penanganan status asinkron (Loading, Success, Error) dengan `FutureBuilder`.

## Fitur dan Halaman Baru (UAS)

**Halaman Album (`lib/views/album_page.dart`)**

- Diakses dari Halaman Detail lewat tombol **Lihat Album**.
- Menampilkan sampul, nama album, artis, dan daftar seluruh lagu dalam album (diurutkan berdasarkan nomor lagu).
- Menampilkan hasil pengolahan data: jumlah lagu, total durasi album (menit), tahun rilis, genre, dan durasi tiap lagu.
- Data diambil dari endpoint `lookup` iTunes API berdasarkan `collectionId`.
- Menangani kondisi Loading, Success, Error (dengan tombol **Coba Lagi**), dan data kosong menggunakan `FutureBuilder`.
- Lagu pada album dapat diketuk untuk membuka Halaman Detail dan memutar preview (tombol "Lihat Album" disembunyikan pada alur ini agar halaman tidak bertumpuk).
- Alur navigasi: Home -> Detail Lagu -> Album -> Detail Lagu.

**Menu Drawer (ikon tiga garis) di Halaman Utama**

- Beranda: kembali ke hasil awal.
- Jelajahi Genre: pintasan pencarian untuk Pop, Rock, Jazz, Hip Hop, dan K-Pop.
- Tentang Aplikasi: membuka halaman baru.

**Halaman Tentang Aplikasi (`lib/views/about_page.dart`)**

- Diakses dari menu Drawer.
- Menampilkan deskripsi aplikasi, identitas pengembang, mata kuliah, dan teknologi yang digunakan.

**Perubahan pendukung**

- Model `Song` ditambah `collectionId`, `trackNumber`, `trackTimeMillis`, `releaseDate`, dan `genre`.
- `ApiService` ditambah `fetchAlbumSongs` dan pesan error yang lebih jelas.
- Halaman Utama dan Halaman Album memiliki tombol **Coba Lagi** saat terjadi error.
- Audio berhenti saat berpindah ke Halaman Album, dan ikon kembali ke "play" saat preview selesai.
- Ditambahkan pengujian unit untuk `Song.fromJson` (`test/widget_test.dart`), dijalankan dengan `flutter test`.

## Teknologi dan Package

- Flutter dan Dart
- [`http`](https://pub.dev/packages/http): permintaan HTTP ke iTunes API
- [`audioplayers`](https://pub.dev/packages/audioplayers): memutar audio preview
- [iTunes Search API](https://developer.apple.com/library/archive/documentation/AudioVideo/Conceptual/iTuneSearchAPI/)

## Struktur Folder

```
lib/
├── main.dart
├── models/song_model.dart
├── services/api_service.dart
└── views/
    ├── home_page.dart
    ├── detail_page.dart
    ├── album_page.dart
    └── about_page.dart
test/
└── widget_test.dart
```

## Langkah Menjalankan Aplikasi

1. Pastikan Flutter SDK sudah terpasang (`flutter doctor`).
2. Clone repositori:
   ```
   git clone https://github.com/ffayyaa/240605110197-UAS-Mobile-Programming-Practicum.git
   cd 240605110197-UAS-Mobile-Programming-Practicum
   ```
3. Ambil dependensi:
   ```
   flutter pub get
   ```
4. Jalankan emulator atau sambungkan perangkat, lalu:
   ```
   flutter run
   ```
5. (Opsional) Jalankan pengujian:
   ```
   flutter test
   ```

Aplikasi memerlukan koneksi internet.