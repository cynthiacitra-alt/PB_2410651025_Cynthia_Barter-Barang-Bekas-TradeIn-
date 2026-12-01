# TradeIn

**Nama:** Cynthia Citra Azaria
**NIM:** 2410651025
**Milestone:** Security/Login Module v1.2

## Jenis Login
Aku pakai **simulasi login**, jadi belum ada server atau database. Pengecekan email dan password dilakukan di dalam aplikasi lewat class `AuthService` di `login_page.dart`. Biar kerasa kayak manggil API, ada `Future.delayed` 1 detik sebelum hasilnya keluar.

## Cara Menjalankan
```
flutter pub get
flutter run -d chrome
```
Habis ngubah `routes` atau `initialRoute`, aplikasinya harus distop dulu terus dijalanin lagi. Hot reload aja ngga cukup. Kalau masih error aneh, coba `flutter clean` dulu.

Alur aplikasinya: buka app langsung ke halaman Login, kalau berhasil masuk ke Home, dan tombol **Logout** di Home balik lagi ke Login.

## Cara Menguji Login
Pakai akun dummy ini:
```
Email    : user@example.com
Password : password123
```
**Akun ini cuma akun uji buat latihan.** Bukan akun asli dan ngga nyambung ke layanan apa pun, jadi jangan masukin email atau password asli.

Skenario yang aku coba:
- Email dan password bener, muncul "Login berhasil" terus pindah ke Home.
- Email atau password salah, muncul "Email atau password salah" dan tetap di halaman Login.
- Email kosong, muncul "Email tidak boleh kosong".
- Email tanpa `@`, muncul "Format email tidak valid".
- Password kosong, muncul "Password tidak boleh kosong".
- Password kurang dari 6 karakter, muncul "Password minimal 6 karakter".
- Klik Logout di Home, balik ke halaman Login.

## Validasi Input
Validasi dipakai pakai `Form` dan `TextFormField`:
- Email ngga boleh kosong dan harus ada tanda `@`.
- Password ngga boleh kosong dan minimal 6 karakter.
- Spasi di awal atau akhir email dibuang otomatis pakai `trim()`.
- Validasi jalan duluan. Kalau ada yang ngga valid, proses login ngga dijalankan.
- Password disembunyiin secara default (`obscureText`) dan bisa dibuka lewat ikon mata.
- Tekan Enter di kolom password langsung menjalankan login.

## Feedback ke Pengguna
- **Lagi proses:** tombol Login dinonaktifin dan muncul lingkaran loading, biar ngga kepencet dua kali.
- **Berhasil:** SnackBar "Login berhasil", terus pindah ke Home.
- **Gagal:** SnackBar "Email atau password salah". Pesannya sengaja dibuat umum, ngga nyebutin mana yang salah.
- **Error tak terduga:** SnackBar "Login gagal. Silakan coba lagi." (ditangani pakai `try/catch` biar aplikasi ngga crash).
- **Input ngga valid:** pesan merah di bawah kolom yang bermasalah.

## Security Checklist
Yang sudah diterapkan:
-  Input divalidasi sebelum diproses.
-  Password disembunyiin (`obscureText`).
-  Email dirapiin pakai `trim()`.
-  Pesan gagal login bersifat umum.
-  Tombol login dinonaktifin pas lagi proses.
-  Password ngga dicetak ke log atau console.
-  Controller dibersihin lewat `dispose()`.
-  Pakai `pushReplacementNamed`, jadi tombol Back ngga balik ke halaman login setelah masuk.
-  Ada pengecekan `mounted` setelah `await`.
-  Ada `try/catch` buat nangkep error.

Yang belum (karena masih simulasi):
-  Email dan password dummy masih ditulis langsung di kode. Aplikasi beneran harus ngecek di server.
-  Belum pakai HTTPS dan token.
-  Belum ada penyimpanan sesi, jadi status login hilang kalau halaman di-refresh.
-  Belum ada pembatasan percobaan login berulang.
-  Halaman lain belum diproteksi, masih bisa dibuka langsung lewat URL tanpa login.

Kesimpulannya, keamanan dasar di sisi input dan tampilan sudah terpenuhi. Keamanan sisi server dan sesi belum ada karena aplikasinya masih simulasi.

## Catatan Privasi
- Email dan password cuma diproses di dalam aplikasi. Ngga dikirim ke server, ngga disimpen, dan ngga dicatat ke log.
- Aplikasi ngga ngumpulin data pribadi dan ngga pakai analitik atau pelacak.
- Akun yang dipakai cuma dummy, jadi jangan masukin data asli.
- Kalau nanti disambungin ke backend, kredensial harus dikirim lewat HTTPS dan password ngga boleh disimpen sebagai teks biasa.
- Data di halaman **Lihat Data API** datang dari JSONPlaceholder (layanan luar).

## Bukti Login dan Validasi
- Screenshot halaman login: [isi link atau tempel gambar]
- Screenshot validasi input: [isi link atau tempel gambar]
- Screenshot login berhasil dan gagal: [isi link atau tempel gambar]
- Video demo: [isi link video]
- Commit Git: [isi hash atau link commit]

## Kendala dan Solusi
- Error `uri_does_not_exist` di `import '../services/auth_service.dart'` karena file `auth_service.dart` ngga ada, padahal `AuthService` udah ditulis di dalam `login_page.dart`. Solusinya hapus baris import itu.
- Muncul garis kuning-hitam "Bottom overflowed by Infinity pixels" di Home karena ada `MaterialApp` yang nyasar di dalam `Column`. Solusinya hapus `MaterialApp` itu dari `HomePage`. Tombol Logout yang tadinya ngga kelihatan juga ikut muncul.
- Aplikasi langsung kebuka di Home, bukan Login, karena `main.dart` masih pakai `home: const HomePage()` dan belum punya `routes`. Solusinya ganti jadi `initialRoute: '/login'` dan `routes` buat `/login` sama `/home`.
- `main()` dan `MyApp` dobel di dua file karena kode awal ditulis dalam satu file. Solusinya `main()` dan `MyApp` cukup di `main.dart`, sedangkan `home_page.dart` isinya `HomePage` aja.
- Layar merah "Unexpected null value" di Chrome setelah ngubah `home:` jadi `routes` yang cuma di-hot reload. Solusinya stop aplikasinya, jalanin lagi pakai `flutter run -d chrome`, dan kalau perlu `flutter clean` terus `flutter pub get`.

## Catatan Penggunaan AI
- **Pakai AI:** Ya
- **Peran:** Explainer dan Reviewer

## Rencana Menuju BAB 10
- Sambungin login ke API beneran (misalnya mock API seperti DummyJSON), cukup ubah isi `AuthService.login()`.
- Simpan sesi atau token biar status login ngga hilang pas aplikasi ditutup atau di-refresh.
- Proteksi halaman lain supaya cuma bisa dibuka setelah login.
- Pindahin `AuthService` ke `lib/services/auth_service.dart` biar struktur lebih rapi.
- Tambahin penanganan error jaringan (koneksi putus, timeout) dengan pesan yang jelas.
- Rapiin nama folder `Screens` jadi `screens`.


# TradeIn

**Nama:** Cynthia Citra Azaria
**NIM:** 2410651025
**Milestone:** API/Data Extension v1.1

## Sumber Data
Aku pakai **REST API publik**, yaitu JSONPlaceholder.

**Endpoint:** https://jsonplaceholder.typicode.com/todos

Alasan pilih ini karena gratis, ngga butuh API key, dan strukturnya simpel buat latihan.

## Struktur JSON Singkat
Datanya berupa list yang isinya objek, contohnya:

json
{
  "userId": 1,
  "id": 1,
  "title": "delectus aut autem",
  "completed": false
}

Di model `TaskItem` aku pakai `id`, `title`, dan `description`. Karena JSONPlaceholder ngga punya field `description`, nilai `completed` aku ubah jadi teks "Status: selesai" atau "Status: belum selesai". Biar ngga berat, aplikasi cuma nampilin 10 data pertama.

## Struktur File Baru
lib/
  models/task_item.dart            -> model data dari JSON
  services/task_api_service.dart   -> ambil data dari API
  pages/api_task_page.dart         -> halaman buat nampilin data


## Cara Menjalankan
flutter pub get
flutter run -d chrome
Setelah kebuka, klik tombol **Lihat Data API** di halaman Home.

## Bukti Data Tampil
- Screenshot / video: [isi link atau tempel gambar]

## Loading, Error, dan Empty State
Aku pakai `FutureBuilder` di `ApiTaskPage`:
- **Loading:** muncul lingkaran loading pas data lagi diambil.
- **Error:** muncul "Data gagal dimuat." plus tombol "Coba Lagi" buat ambil data ulang. Di service ada timeout 10 detik dan pengecekan status code 200.
- **Empty:** muncul "Belum ada data tersedia." kalau datanya kosong.

## Kendala dan Solusi
`flutter pub get` gagal karena ada blok `dependencies:` dobel di `pubspec.yaml` solusinya Hapus blok yang dobel, terus jalanin `flutter pub get` lagi 
Semua kode merah karena package belum kepasang solusinya Perbaiki `pubspec.yaml` dan jalanin `flutter pub get` 
Tombol API ngga muncul karena `main.dart` masih ngarah ke `DataPage` solusinya Ubah `home:` jadi `HomePage()` lalu restart aplikasi 

## Catatan Penggunaan AI
- **Pakai AI:** Ya
- **Peran:** Explainer dan Scaffolder
- **Dipakai buat:** memahami isi modul BAB 8, bikin kode awal model, service, dan halaman, serta cari tahu penyebab error
- **Yang aku ubah/uji sendiri:** [isi, contoh: nyesuain letak file ke struktur projectku, nambahin tombol di HomePage, ngetes di Chrome]
- **Data sensitif dimasukin ke AI:** Tidak

## Rencana Menuju BAB 9
mungkin mau lanjut bikin Security/Login Module v1.2, yaitu halaman login dengan validasi form, terus disambungin ke halaman data yang udah ada.


# TradeIn

## Deskripsi
TradeIn adalah platform untuk saling menukar barang bekas yang masih layak pakai tanpa transaksi uang tunai.

## Milestone Saat Ini
Data Module v0.3

## Versi
v0.3 - Data Module

## Struktur Proyek
```
lib/
├── main.dart
├── models/
│   └── task.dart
├── Screens/
│   ├── home_page.dart
│   ├── feature_page.dart
│   ├── data_page.dart
│   ├── form_page.dart
│   └── profile_page.dart
└── widgets/
    └── task_card.dart
```

## Daftar Screen
- Home
- Daftar Tugas / Data Module
- Form Tambah atau Edit Data
- Profil

## Model Data
Task:
- id
- title
- description

## Sumber Data
Data sementara di memori aplikasi menggunakan List dan mock data.

## Fitur BAB 7
- Menambahkan model data sederhana.
- Menambahkan local/mock data.
- Menampilkan daftar data menggunakan ListView.builder dan widget TaskCard.
- Menambahkan fitur tambah data.
- Menambahkan fitur ubah data sederhana.
- Menambahkan fitur hapus data.
- Menambahkan empty state ketika data kosong.
- Menambahkan SnackBar sebagai user feedback.
- Memastikan navigasi v0.1 dan Form & Validation v0.2 tetap berjalan.

## Cara Menjalankan
```
flutter pub get
flutter run -d chrome
```

## Skenario Uji
- Data awal tampil.
- Tambah data.
- Ubah data.
- Hapus data.
- Empty state.
- Navigasi tetap berjalan.
- Form lama tetap berjalan.

## Kendala
SDK flutternya hilang tanpa aku ketahui .

## Bukti Running

## Catatan Penggunaan AI
Saya menggunakan AI untuk membantu menyelesaikan error yang dimana errornya itu sdknya tetiba hilang jadi harus memulihkan dengan cara bertanya bagaimana langkah-nya di ai.

## Catatan Keamanan Data
Data yang digunakan merupakan data simulasi dan tidak memuat data pribadi nyata, API key, token, password, credential, atau data sensitif.



# TradeIn

## Deskripsi
TradeIn Platform untuk saling menukar barang bekas yang masih layak pakai tanpa transaksi uang tunai.

## Milestone Saat Ini
Form & Validation v0.2

## Versi
v0.2 - Form & Validation

## Daftar Screen
- Home
- Fitur Utama / Daftar Tugas
- Profil / Input Pengguna
- Form Validasi (baru di BAB 6)

## Cara Menjalankan
flutter run -d chrome

## Fitur BAB 6
- Menambahkan form input pengguna.
- Menggunakan TextFormField untuk input yang divalidasi.
- Menambahkan validasi wajib diisi.
- Menambahkan validasi panjang minimal atau format email sederhana.
- Menampilkan pesan error pada input tidak valid.
- Menampilkan user feedback menggunakan SnackBar.
- Menggunakan state sederhana untuk menampilkan status input.
- Memastikan navigasi v0.1 tetap berjalan.

## Aturan Validasi
- Nama tidak boleh kosong.
- Nama minimal 3 karakter.
- Email tidak boleh kosong.
- Email harus mengandung tanda @.

## Skenario Uji
- Form kosong
- Nama terlalu pendek
- Email tidak valid
- Form valid
- Navigasi tetap berjalan

## Bukti Running
Tambahkan screenshot atau link video singkat aplikasi berjalan.

## Catatan Penggunaan AI
Tidak ada




# TradeIn

## Deskripsi
TradeIn Platform untuk saling menukar barang bekas yang masih layak pakai tanpa transaksi uang tunai.

## Milestone Saat Ini
Navigation v0.1

## Versi
v0.1 - Navigation

## Daftar Screen
- Home
- Fitur Utama / Daftar Tugas
- Profil / Input Pengguna

## Fitur BAB 5
- Navigasi dari Home ke screen lain.
- Tombol kembali menggunakan Navigator.pop.
- Event handling menggunakan onPressed.
- Input pengguna sederhana menggunakan TextField.
- Respons sederhana menggunakan SnackBar.

## Cara Menjalankan
flutter run -d chrome

## Bukti Running
Tambahkan screenshot atau link video singkat aplikasi berjalan.

## Catatan Penggunaan AI
Tidak ada