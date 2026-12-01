# CHANGELOG

## v1.3 - Feature Enhancement
Tanggal: [01-desember-2026]

Perubahan:
- Menambahkan fitur search pada daftar data contoh (halaman Cari Data).
- Search dapat memfilter data berdasarkan kata kunci, tanpa membedakan huruf besar/kecil.
- Menambahkan pesan "Data tidak ditemukan" jika hasil pencarian kosong.
- Menambahkan halaman profil pengguna simulatif (nama dan email dummy, dengan catatan bahwa data hanya untuk pembelajaran).
- Menambahkan fitur dark mode sederhana dengan saklar Mode Gelap di halaman Home (ThemeMode).
- Menambahkan fitur refresh data pada halaman Data dari API (RefreshIndicator dan tombol refresh di AppBar).
- Menambahkan tombol Cari Data di halaman Home.
- Memperbarui README dengan cara penggunaan fitur.

Bukti:
- Screenshot halaman search (hasil ditemukan dan hasil kosong).
- Screenshot halaman profil pengguna.
- Screenshot tampilan dark mode dan mode terang.
- Screenshot atau video refresh data (indikator refresh dan SnackBar "Data berhasil diperbarui").
- Video singkat penggunaan fitur.
- Commit Git terkait fitur v1.3.


## v1.2 - Security/Login Module
Tanggal: 01-desember-2026
Perubahan:
- Menambahkan halaman login atau simulasi login.
- Menambahkan validasi input email/username dan password.
- Menambahkan feedback login berhasil/gagal.
- Menambahkan password obscure atau mekanisme penyembunyian password.
- Menambahkan security checklist sederhana.
- Menambahkan catatan privasi dasar.
- Memperbarui README dan catatan penggunaan AI jika digunakan.

Bukti:
- Screenshot/video halaman login tersedia.
- Screenshot/video validasi input tersedia.
- Security checklist tersedia.
- Catatan privasi dasar tersedia.
- Commit Git tersedia.
- Catatan kendala dan solusi tersedia.

## v1.1 - API/Data Extension
Tanggal:26-november-2026
Perubahan:
- Menambahkan sumber data REST API/mock API/local JSON.
- Membuat model data berdasarkan struktur JSON.
- Membuat service untuk mengambil atau membaca data.
- Menampilkan data pada screen aplikasi.
- Menambahkan loading, error, dan empty state.
- Memperbarui README dan catatan penggunaan AI jika digunakan.

Bukti:
- Screenshot data tampil tersedia.
- Screenshot/video loading/error/empty state tersedia jika memungkinkan.
- Commit Git tersedia.
- Catatan kendala dan solusi tersedia.

## v0.3 - Data Module
Tanggal: 2026-11-03

Perubahan:
- Menambahkan model data `Task` (id, title, description) di `lib/models/task.dart`.
- Menambahkan local/mock data berupa List di memori aplikasi sebagai data awal TradeIn.
- Menambahkan halaman daftar data (`data_page.dart`) yang menampilkan data dengan `ListView.builder`.
- Menambahkan widget reusable `TaskCard` (`lib/widgets/task_card.dart`) untuk menampilkan satu item pada daftar.
- Menambahkan fitur tambah data melalui `form_page.dart`.
- Menambahkan fitur ubah data sederhana melalui form yang sama.
- Menambahkan fitur hapus data.
- Menambahkan empty state ketika data kosong.
- Menambahkan SnackBar sebagai user feedback setelah tambah, ubah, dan hapus data.
- Memastikan navigasi v0.1 dan Form & Validation v0.2 tetap berjalan.


## v0.2 - Form & Validation
Tanggal: [2026-10-27]

Perubahan:
- Menambahkan form input pengguna.
- Menggunakan TextFormField untuk input yang divalidasi.
- Menambahkan validasi input wajib diisi.
- Menambahkan validasi panjang minimal atau format sederhana.
- Menambahkan pesan error pada input tidak valid.
- Menambahkan SnackBar sebagai user feedback.
- Menambahkan state sederhana untuk menampilkan status input.
- Memastikan navigasi v0.1 tetap berjalan.

Bukti:
- Screenshot/video aplikasi berjalan tersedia.
- Screenshot/video skenario uji validasi tersedia.
- Commit Git tersedia.
- AI_USAGE.md tersedia jika AI digunakan secara signifikan.


# CHANGELOG

## v0.1 - Navigation
Tanggal: [2026-10-20]

Perubahan:
- Menambahkan minimal tiga screen utama.
- Menambahkan navigasi dari Home ke screen lain.
- Menambahkan tombol kembali menggunakan Navigator.pop.
- Menambahkan event handling pada tombol.
- Menambahkan input pengguna sederhana menggunakan TextField.
- Menambahkan respons sederhana menggunakan SnackBar.
- Memperbarui README dengan daftar screen dan cara menjalankan aplikasi.

Bukti:
- Screenshot/video aplikasi berjalan tersedia.
- Commit Git tersedia.# CHANGELOG


## Versi
v0.0 - Prototype

## Fitur Prototype v0.0
- Menampilkan nama aplikasi
- Menampilkan deskripsi aplikasi
- Menampilkan identitas pengembang
- Menampilkan target pengguna
- Menampilkan tombol interaktif sederhana dengan SnackBar