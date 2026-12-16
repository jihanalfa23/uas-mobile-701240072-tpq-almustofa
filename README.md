# TPQ Al-Mustofa

Aplikasi mobile Flutter untuk **mendaftar kelas mengaji TPQ Al-Mustofa** (Jambi). Pengguna dapat melihat paket belajar online dan tatap muka, memasukkannya ke keranjang, mengisi formulir pendaftaran, lalu melihat dan mengelola riwayat pendaftaran.

## Masalah yang diselesaikan

Pendaftaran kelas mengaji selama ini dilakukan secara manual lewat blog dan WhatsApp. Calon peserta tidak memiliki etalase paket yang rapi, dan pengelola tidak memiliki catatan pendaftaran yang tertata. Aplikasi ini menjadi etalase paket sekaligus pencatat pendaftaran di perangkat pengguna.

## Identitas

| | |
|---|---|
| Nama | Jihan Alfa Hidayah |
| NIM | 701240072 |
| Kelas | SI 5C |
| Mata kuliah | Pemrograman Mobile (SIF65005) |
| Dosen pengampu | Ahmad Nasukha, S.Hum., M.S.I |

## Tautan

- **Unduh APK (v1.0.0):** https://github.com/jihanalfa23/uas-mobile-701240072-tpq-almustofa/releases/tag/v1.0.0
- **Video penjelasan:** GANTI_DENGAN_TAUTAN_VIDEO
- **Blog TPQ Al-Mustofa:** https://tpqalmustofa-jambi.blogspot.com

## Daftar fitur

- **Halaman sambutan** animasi dengan logo TPQ dan tombol *Mulai Belajar*.
- **Katalog paket dari REST API** (data JSON) dengan empat kondisi tampilan: memuat (*loading*), berhasil, kosong, dan galat dengan tombol **Coba Lagi**.
- **Pencarian dan filter kategori** (Semua, Online, Tatap Muka).
- **Detail paket**: deskripsi, jumlah pertemuan, fasilitas, dan harga. Data dikirim antarhalaman.
- **Keranjang** dengan Provider: tambah, kurangi, hapus, total harga otomatis, dan lencana jumlah item.
- **Formulir pendaftaran** dengan validasi lengkap (nama, nomor WhatsApp, usia, program, alamat wajib untuk paket tatap muka, jadwal, metode pembayaran).
- **Riwayat pendaftaran** tersimpan permanen di SQLite dengan **CRUD lengkap**: tambah, lihat, ubah, dan hapus dengan dialog konfirmasi.
- **Unit test** untuk logika keranjang (`flutter test`).
- Nama dan ikon aplikasi dikustomisasi serta dibangun sebagai **APK release**.

## Screenshot

<table>
  <tr>
    <td align="center"><img src="screenshots/01-sambutan.jpeg" width="200"><br><sub>Halaman sambutan</sub></td>
    <td align="center"><img src="screenshots/02-katalog.jpeg" width="200"><br><sub>Katalog paket</sub></td>
    <td align="center"><img src="screenshots/03-detail.jpeg" width="200"><br><sub>Detail paket</sub></td>
    <td align="center"><img src="screenshots/04-keranjang.jpeg" width="200"><br><sub>Keranjang</sub></td>
  </tr>
  <tr>
    <td align="center"><img src="screenshots/05-form-validasi.jpeg" width="200"><br><sub>Validasi formulir</sub></td>
    <td align="center"><img src="screenshots/06-riwayat.jpeg" width="200"><br><sub>Riwayat pendaftaran</sub></td>
    <td align="center"><img src="screenshots/07-error-coba-lagi.jpeg" width="200"><br><sub>Galat dan Coba Lagi</sub></td>
    <td align="center"><img src="screenshots/08-ikon-aplikasi.jpeg" width="200"><br><sub>Ikon aplikasi</sub></td>
  </tr>
</table>

## Teknologi dan paket

| Komponen | Keterangan |
|---|---|
| Framework | Flutter 3.47.5 (stable), Dart 3.13.4, Material 3 |
| State management | `provider` ^6.1.6 |
| REST API | `http` ^1.7.0 (data JSON `data/paket_tpq.json`) |
| Database lokal | `sqflite` ^2.4.6 dan `path` ^1.9.1 (SQLite) |
| Format angka dan tanggal | `intl` ^0.20.3 |
| Ikon aplikasi | `flutter_launcher_icons` ^0.14.4 (dev dependency) |
| Pengujian | `flutter_test` |

## Struktur folder

```
lib/
├── main.dart
├── models/        paket.dart, cart_item.dart, pendaftaran.dart
├── services/      api_service.dart, database_service.dart
├── providers/     cart_provider.dart, pendaftaran_provider.dart
├── screens/       splash, katalog, detail, cart, checkout, riwayat
├── widgets/       paket_card.dart, cart_icon_button.dart, logo_bulat.dart
└── theme/         app_theme.dart
data/              paket_tpq.json (sumber data katalog)
test/              cart_provider_test.dart
assets/            icon/, images/
```

## Rancangan data

**Katalog (JSON)**: `id`, `name`, `category`, `price`, `unit`, `meetings`, `frequency`, `description`, `features`, `image`, `is_popular`.

**Tabel SQLite `pendaftaran`**: `id`, `kode`, `tanggal`, `nama`, `whatsapp`, `usia`, `program`, `alamat`, `jadwal`, `metode_bayar`, `items`, `total`, `status`.

## Cara menjalankan proyek

Prasyarat: Flutter SDK dan perangkat atau emulator **Android** (SQLite tidak berjalan di web).

```bash
git clone https://github.com/jihanalfa23/uas-mobile-701240072-tpq-almustofa.git
cd uas-mobile-701240072-tpq-almustofa
flutter pub get
flutter run
```

Sumber data katalog diambil dari berkas `data/paket_tpq.json` di repositori ini lewat alamat *raw* GitHub yang diatur di `lib/services/api_service.dart`. Tidak diperlukan konfigurasi backend atau kunci API lain.

Pemeriksaan dan pengujian:

```bash
flutter analyze
flutter test
```

Membangun APK release:

```bash
flutter build apk --release
```

## Pengujian perangkat

APK release diuji di **Vivo V29 (model V2250), Android 15 (API 35)**.

## Sumber aset dan pustaka

- Logo TPQ Al-Mustofa adalah milik TPQ Al-Mustofa.
- Gambar sampul paket pada data katalog memakai layanan placeholder placehold.co.
- Ikon antarmuka memakai Material Icons bawaan Flutter.
- Paket pub.dev: provider, http, sqflite, path, intl, dan flutter_launcher_icons sesuai daftar di atas.
- Alat bantu AI dipakai untuk membantu menulis sebagian kode. Rinciannya dicatat di lampiran laporan.
