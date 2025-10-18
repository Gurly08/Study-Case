// Yeay siap! 🎉 Berikut ini **5 soal latihan versi baru** yang sepenuhnya **relevan dengan materi 16–22** dan **tidak mengulang kasus lama**, tapi tetap memperkuat pemahaman kamu terhadap:

// * Fungsi modular
// * Getter-setter & validasi
// * Mixin
// * Inheritance & polymorphism
// * Pengelolaan data berbasis CLI

// ---

// ## ✳️ Format Soal

// Semua soal memakai format:
// 📘 **Judul + relevansi materi**
// 📝 **Deskripsi singkat kasus**
// 📦 **Blok kode awal (rangka utama)**
// 🧠 **Tugas pengerjaan (step by step)**

// ---

// ### 🧠 **Soal 1 – Evaluasi Pegawai (Modularisasi + Mixin + Getter-Setter)**

// **Relevan ke:** Materi 16 (fungsi), 19 (mixin), 20 (struktur modular)

// 📝 Deskripsi Singkat:
// Setiap pegawai memiliki nama, divisi, dan skor performa. Skor dikonversi ke status (`Baik`, `Cukup`, `Kurang`) berdasarkan rentang nilai.

// ```dart
// // TODO: Buat class Pegawai dengan getter-setter validasi skor
// // TODO: Gunakan mixin Formatter untuk format angka dan status
// // TODO: Fungsi cetakLaporan(List<Pegawai>)

// void main() {
//   // TODO: Buat beberapa Pegawai
//   // TODO: Panggil cetakLaporan()
// }
// ```

// **Tugas:**

// 1. Class `Pegawai` memiliki `_nama`, `_divisi`, `_skor` (private).
// 2. Setter `skor` hanya terima 0.0–5.0.
// 3. Mixin `Formatter` mengubah skor menjadi status evaluasi:

//    * ≥ 4.0: **Baik**
//    * 2.5–3.9: **Cukup**
//    * < 2.5: **Kurang**
// 4. Fungsi `cetakLaporan()` menampilkan nama, divisi, skor (2 digit), dan status.
// 5. Di `main()`, buat 4 pegawai, lalu tampilkan laporannya.

// ---

// ### 🧠 **Soal 2 – Inventaris Gudang Modular (Modularisasi + Getter-Setter + Filtering)**

// **Relevan ke:** Materi 16, 17, 20

// 📝 Deskripsi Singkat:
// Sistem inventaris menyimpan barang dalam gudang dan dapat memfilter berdasarkan stok yang “hampir habis” (stok < 10).

// ```dart
// // class Barang { // TODO: _nama, _stok, _kategori, _harga }
// // void tampilkanBarang(Barang b) { ... }
// // List<Barang> filterHabis(List<Barang>) { ... }

// void main() {
//   // TODO: buat list barang
//   // TODO: tampilkan barang yang stoknya hampir habis
// }
// ```

// **Tugas:**

// 1. Class `Barang`: `_nama`, `_stok`, `_kategori`, `_harga` (private) + validasi di setter.
// 2. Fungsi `filterHabis()` mengembalikan List<Barang> dengan stok < 10.
// 3. Buat fungsi `tampilkanBarang()` untuk cetak info tiap barang.
// 4. Cetak hasil filter barang habis dari list awal (isi minimal 6 data).

// ---

// ### 🧠 **Soal 3 – Sistem Tiket Bioskop (Inheritance + Getter-Setter + Mixin)**

// **Relevan ke:** Materi 18, 19, 21

// 📝 Deskripsi Singkat:
// Tiket dibagi menjadi dua jenis: Reguler dan VIP. Harga reguler tetap, sedangkan VIP memiliki tambahan biaya fasilitas.

// ```dart
// // class Tiket { // TODO: _film, _harga }
// // class TiketVIP extends Tiket { // TODO: _biayaFasilitas }
// // Gunakan mixin Formatter
// // Hitung total bayar & cetak tiket

// void main() {
//   // TODO: buat list tiket campuran Reguler & VIP
//   // TODO: tampilkan detail semua tiket
// }
// ```

// **Tugas:**

// 1. Buat class `Tiket` (film, harga).
// 2. Buat class `TiketVIP` extends `Tiket`, tambahkan `biayaFasilitas`.
// 3. Gunakan getter-setter untuk validasi (harga > 0).
// 4. Tambahkan method `cetak()` untuk mencetak info tiket.
// 5. Gunakan `List<Tiket>` yang berisi reguler & VIP.
// 6. Gunakan polymorphism untuk menampilkan semua tiket.

// ---

// ### 🧠 **Soal 4 – Transaksi & Penyesuaian Stok (Object + Modularisasi + Kasir CLI)**

// **Relevan ke:** Materi 16–22

// 📝 Deskripsi Singkat:
// Saat pelanggan membeli barang, stok gudang harus berkurang. Program harus menangani pembelian, mencetak struk, dan memvalidasi stok.

// ```dart
// // class Barang { ... } // TODO: getter/setter + tampilkanInfo()
// // class ItemTransaksi { Barang barang; int qty; }
// // class Kasir { List<ItemTransaksi> transaksi }
// // void prosesPembelian()

// void main() {
//   // TODO: buat gudang, kasir, pembelian
// }
// ```

// **Tugas:**

// 1. Class `Barang` memiliki nama, kategori, harga, stok.
// 2. Buat `ItemTransaksi` yang mewakili barang dibeli + qty.
// 3. `Kasir` menampung List<ItemTransaksi>.
// 4. Setiap pembelian, stok barang berkurang.
// 5. Jika qty > stok, beri error.
// 6. Cetak struk: nama barang, total bayar, kembalian.

// ---

// ### 🧠 **Soal 5 – Absensi Mahasiswa Modular (Polymorphism + Getter Setter + CLI)**

// **Relevan ke:** Materi 18, 20, 21, 22

// 📝 Deskripsi Singkat:
// Mahasiswa bisa hadir atau izin. Tipe MahasiswaAktif memiliki tambahan data semester dan wajib hadir minimal 80%.

// ```dart
// // class Mahasiswa { ... }
// // class MahasiswaAktif extends Mahasiswa { ... }
// // void tampilkanAbsensi(List<Mahasiswa>)

// void main() {
//   // TODO: buat daftar mahasiswa aktif & biasa
//   // TODO: tampilkan laporan kehadiran
// }
// ```

// **Tugas:**

// 1. Class `Mahasiswa`: nama, hadir (dalam persen).
// 2. Setter kehadiran harus antara 0–100.
// 3. Class `MahasiswaAktif` punya semester.
// 4. Override method `lapor()`:

//    * Jika hadir < 80%, tampilkan “Belum Memenuhi Syarat”.
// 5. Buat list campuran, cetak status kehadiran dengan polymorphism.

// ---

// Kalau kamu siap, bilang aja:

// > ✅ “Lanjut, aku kerjain mulai dari soal 1!”

// Kalau kamu pengin **jawaban contoh bayangan** atau arahan dulu kayak sebelumnya juga boleh!
// Semangat! 💪
