# Money Tracker

## Deskripsi Proyek

Money Tracker merupakan aplikasi berbasis mobile yang dikembangkan menggunakan Flutter dan bahasa pemrograman Dart. Aplikasi ini dirancang untuk membantu pengguna dalam mengelola dan memantau kondisi keuangan pribadi melalui pencatatan transaksi pemasukan (*income*) dan pengeluaran (*expense*).

Aplikasi ini menyediakan dashboard yang menampilkan ringkasan keuangan, daftar transaksi, serta fitur untuk menambahkan, mengubah, dan menghapus transaksi. Data transaksi disimpan secara lokal menggunakan SQLite sehingga informasi tetap tersimpan meskipun aplikasi ditutup.

Aplikasi ini memiliki antarmuka yang sederhana dan mudah digunakan dengan dominasi warna ungu dan lavender.

## Fitur Aplikasi

Berikut merupakan fitur-fitur yang tersedia dalam aplikasi Money Tracker:

1. **Home Dashboard**
   - Menampilkan sapaan kepada pengguna.
   - Menampilkan informasi total saldo (*total balance*).
   - Menampilkan ringkasan total pemasukan (*income*) dan pengeluaran (*expense*).
   - Menampilkan daftar transaksi terbaru (*recent transactions*).
   - Menyediakan akses cepat untuk menambahkan transaksi baru.
2. **Transaction Management**
   - Menampilkan seluruh daftar transaksi.
   - Menyediakan fitur untuk menambahkan transaksi baru.
   - Menyediakan fitur untuk mengubah informasi transaksi.
   - Menyediakan fitur untuk menghapus transaksi.
   - Menampilkan informasi transaksi berupa judul, kategori, tipe, nominal, tanggal, dan catatan.
3. **Transaction Filter**
   - Menampilkan seluruh transaksi melalui filter All.
   - Menampilkan transaksi pemasukan melalui filter Income.
   - Menampilkan transaksi pengeluaran melalui filter Expense.
4. **Financial Summary**
   - Menghitung total pemasukan secara otomatis.
   - Menghitung total pengeluaran secara otomatis.
   - Menghitung saldo berdasarkan selisih total pemasukan dan pengeluaran.

## Teknologi yang Digunakan

- **Flutter** – Framework untuk pengembangan aplikasi mobile.
- **Dart** – Bahasa pemrograman yang digunakan.
- **Material UI** – Komponen antarmuka aplikasi.
- **SQLite (sqflite)** – Database lokal untuk menyimpan data transaksi.
- **Path** – Digunakan untuk mengelola lokasi penyimpanan database.
- **Visual Studio Code / Android Studio** – Lingkungan pengembangan aplikasi.
- **Android Emulator** – Digunakan untuk menjalankan dan menguji aplikasi.

## Struktur Folder

```text
Task14-PPB-MoneyTracker/
│
├── lib/
│   ├── main.dart
│   │
│   ├── models/
│   │   └── transaction_model.dart
│   │
│   ├── database/
│   │   └── database_helper.dart
│   │
│   ├── repositories/
│   │   └── transaction_repository.dart
│   │
│   ├── pages/
│   │   ├── home_page.dart
│   │   ├── add_transaction_page.dart
│   │   ├── edit_transaction_page.dart
│   │   └── all_transactions_page.dart
│   │
│   ├── widgets/
│   │   ├── summary_card.dart
│   │   └── transaction_tile.dart
│   │
│   └── theme/
│       └── app_theme.dart
│
├── test/
│   └── widget_test.dart
│
├── android/
├── ios/
├── web/
│
├── pubspec.yaml
└── README.md
```

## Cara Menjalankan Aplikasi

Pastikan Flutter dan Dart sudah terpasang pada perangkat.

1. Clone repository:

   ```bash
   git clone https://github.com/nabilainiya/Task14-PPB-MoneyTracker
   ```

2. Masuk ke direktori proyek:

   ```bash
   cd Task14-PPB-MoneyTracker
   ```

3. Unduh seluruh dependency:

   ```bash
   flutter pub get
   ```

4. Jalankan aplikasi:

   ```bash
   flutter run
   ```

## Catatan

Aplikasi ini merupakan tugas dalam pengembangan aplikasi mobile menggunakan Flutter. Data transaksi yang ditampilkan pada aplikasi dapat berupa data contoh (*dummy data*) untuk keperluan pengujian fitur dashboard dan perhitungan keuangan.

Penyimpanan data menggunakan SQLite secara lokal pada perangkat sehingga data transaksi tetap tersedia setelah aplikasi ditutup dan dijalankan kembali.

---

**Dikembangkan sebagai bagian dari tugas mata kuliah Pemrograman Perangkat Bergerak (PPB).**
