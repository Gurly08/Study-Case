// Berikut 5 soal baru dengan format dan gaya **persis seperti template soal sebelumnya**, dan semuanya **relevan dengan materi Dart 16–22 (fungsi, modularisasi, getter-setter, mixin, inheritance, polymorphism, CLI)** — tanpa mengulang kasus lama!

// ---

// ### 🧠 **Soal 1 – Manajemen Karyawan Kontrak (Getter-Setter + Modular + Formatter)**

// **Relevan ke:** Materi 17, 19, 20

// 📝 Deskripsi Singkat:
// Sebuah perusahaan memiliki karyawan kontrak dengan nama, lama kontrak (bulan), dan gaji bulanan. Gaji total dihitung dari durasi kontrak.

// ```dart
// // class KaryawanKontrak { // TODO: _nama, _durasi, _gajiBulanan }
// // mixin Formatter { ... }
// // double hitungTotalGaji(KaryawanKontrak k) { ... }

// void main() {
//   // TODO: Buat 3 karyawan dan tampilkan total gaji mereka
// }
// ```

// **Tugas:**

// 1. Class `KaryawanKontrak` memiliki field `_nama`, `_durasi` (bulan), `_gajiBulanan`.
// 2. Setter `durasi` harus positif, `gajiBulanan` > 1 juta.
// 3. Gunakan `mixin Formatter` untuk menampilkan format uang (`Rp`).
// 4. Buat fungsi `hitungTotalGaji()` dan tampilkan hasilnya.
// 5. Di `main()`, buat 3 objek dan tampilkan total gaji masing-masing.

// ---

// ### 🧠 **Soal 2 – Riwayat Booking Hotel (Fungsi Modular + Inheritance + CLI)**

// **Relevan ke:** Materi 16, 18, 21

// 📝 Deskripsi Singkat:
// Hotel menerima tamu Reguler dan VIP. VIP mendapatkan layanan tambahan dan diskon khusus. Program menampilkan ringkasan booking dari kedua jenis tamu.

// ```dart
// // class Tamu { // TODO: nama, hariMenginap, hargaPerMalam }
// // class TamuVIP extends Tamu { // TODO: diskon }
// // double hitungTotal(Tamu t) { ... }

// void main() {
//   // TODO: Buat list tamu reguler dan VIP, tampilkan ringkasan booking
// }
// ```

// **Tugas:**

// 1. Class `Tamu`: nama, hariMenginap, hargaPerMalam (getter-setter).
// 2. `TamuVIP` extends `Tamu`, dengan tambahan diskon persen.
// 3. Fungsi `hitungTotal()` menghitung total bayar (dengan/ tanpa diskon).
// 4. Gunakan polymorphism untuk hitung & tampilkan total bayar masing-masing tamu.
// 5. Cetak laporan booking dengan nama, total bayar.

// ---

// ### 🧠 **Soal 3 – Laporan Penjualan Harian (Mixin + Modularisasi + CLI)**

// **Relevan ke:** Materi 16, 19, 20

// 📝 Deskripsi Singkat:
// Sebuah toko mencatat produk yang terjual hari ini dan ingin menampilkan laporan dengan format rupiah dan filter produk terlaris (> 10 pcs).

// ```dart
// // class ProdukTerjual { // TODO: _nama, _jumlah, _hargaSatuan }
// // mixin Formatter { ... }
// // void cetakLaporan(List<ProdukTerjual>)
// // List<ProdukTerjual> filterTerlaris(...)

// void main() {
//   // TODO: buat daftar produk & tampilkan laporan terlaris
// }
// ```

// **Tugas:**

// 1. Class `ProdukTerjual` memiliki `_nama`, `_jumlah`, `_hargaSatuan` (getter-setter).
// 2. Mixin `Formatter` untuk menampilkan total dengan format `Rp`.
// 3. Fungsi `filterTerlaris()` mengembalikan produk dengan jumlah > 10.
// 4. `cetakLaporan()` menampilkan nama, jumlah, total harga.
// 5. Di `main()`, buat 5 produk dan tampilkan hanya yang terlaris.

// ---

// ### 🧠 **Soal 4 – Data Warga RT (Inheritance + CLI + Filtering)**

// **Relevan ke:** Materi 18, 20, 22//

// 📝 Deskripsi Singkat:
// Ketua RT ingin membuat program pendataan warga tetap dan warga kos. Warga kos memiliki masa tinggal yang dibatasi.

// ```dart
// // class Warga { // TODO: _nama, _usia }
// // class WargaKos extends Warga { // TODO: masaTinggalBulan }
// // void tampilkanData(List<Warga>)

// void main() {
//   // TODO: buat list warga tetap & kos, lalu tampilkan
// }
// ```//

// **Tugas:**

// 1. Class `Warga`: nama dan usia.
// 2. Class `WargaKos` extends `Warga`, punya masaTinggalBulan.
// 3. Gunakan polymorphism, override `info()` pada `WargaKos` agar tampil masa tinggal.
// 4. Fungsi `tampilkanData()` menampilkan data semua warga dengan info yang sesuai.
// 5. Cetak daftar warga tetap & kos dengan format yang berbeda.

// ---

// ### 🧠 **Soal 5 – Sistem Kursus Online (Modularisasi + Setter Validasi + Enum)**

// **Relevan ke:** Materi 16, 17, 21, 22

// 📝 Deskripsi Singkat:
// Peserta kursus memiliki nama, kursus yang diambil (dengan enum), dan skor evaluasi. Skor digunakan untuk menentukan status kelulusan.

// ```dart
// // enum JenisKursus { Flutter, UIUX, Data }
// // class PesertaKursus { // TODO: _nama, _kursus, _skor }
// // String evaluasi(PesertaKursus p) { ... }

// void main() {
//   // TODO: buat daftar peserta dan tampilkan hasil evaluasi
// }
// ```

// **Tugas:**

// 1. Buat `enum JenisKursus` untuk pilihan kursus.
// 2. Class `PesertaKursus` dengan nama, kursus, skor evaluasi.
// 3. Setter skor hanya terima nilai 0.0 – 100.0.
// 4. Fungsi `evaluasi()` mengembalikan:

//    * ≥ 85 → **Lulus dengan Baik**
//    * 70–84 → **Lulus**
//    * < 70 → **Belum Lulus**
// 5. Cetak hasil evaluasi semua peserta dengan nama + status.

// ---

// Kalau kamu siap, tinggal bilang aja:

// > ✅ “Lanjut, aku kerjain mulai dari soal 1!”

// Atau kalau kamu ingin *spoiler jawaban contoh / template awal*, tinggal minta ya. Semangat terus belajarnya! 🚀
