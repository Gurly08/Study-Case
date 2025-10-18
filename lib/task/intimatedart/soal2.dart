// Berikut **5 soal latihan “Intermediate 2”** yang menggabungkan konsep‐konsep Materi 9 – 15.
// Tiap soal memakai format lengkap:

// * Tema & deskripsi konteks
// * Contoh kode awal (starter) – **belum selesai**
// * Cara baca sintaks baru (jika ada)
// * Tugas rinci yang harus kamu kerjakan
//   (jangan khawatir, jawaban tidak disertakan agar kamu bisa praktik sendiri)

// ---

// ### 🧠 **Soal 1 – Inventori Gudang (Class + Getter‑Setter + List of Object)**

// **Relevan ke:** Materi 9 (Class), 10 (List of Object), 13 (Enkapsulasi)

// **Deskripsi singkat**
// Kelola stok barang di gudang. Setiap barang punya nama, stok, dan harga satuan.

// ```dart
// class Barang {
//   String _nama = '';
//   int _stok = 0;
//   int _harga = 0;

//   // TODO: buat getter & setter dengan validasi
// }

// void main() {
//   List<Barang> daftar = [];
//   // TODO: tambahkan barang & tampilkan laporan
// }
// ```

// **Cara baca sintaks**

// * `_nama` → variabel private
// * `get` / `set` → akses aman

// **Tugas:**

// 1. Buat getter `nama`, `stok`, `harga`.
// 2. Setter harus menolak nama kosong, stok/harga < 0 (gunakan `throw Exception`).
// 3. Tambahkan method `printInfo()` di class.
// 4. Di `main()`, buat 3 barang, simpan ke `List<Barang>`, lalu tampilkan semua info.
// 5. Hitung total nilai persediaan (`stok * harga`) dan cetak.

// ---

// ### 🧠 **Soal 2 – Sistem Gaji Karyawan (Inheritance + Exception Handling)**

// **Relevan ke:** Materi 11, 14

// **Deskripsi singkat**
// Hitung gaji bulanan dua tipe karyawan: Tetap & Freelance.

// ```dart
// abstract class Karyawan {
//   String nama;
//   Karyawan(this.nama);
//   double hitungGaji();
// }

// class KaryawanTetap extends Karyawan {
//   // TODO
// }

// class KaryawanFreelance extends Karyawan {
//   // TODO
// }

// void main() {
//   // TODO: uji dengan try‑catch
// }
// ```

// **Cara baca sintaks**

// * `abstract class` = tidak dapat di‑new langsung.
// * `extends` + `@override` untuk pewarisan.

// **Tugas:**

// 1. `KaryawanTetap` butuh properti `gajiPokok`.
// 2. `KaryawanFreelance` butuh `jamKerja` & `upahPerJam`.
// 3. Constructor harus **melempar Exception** jika gaji ≤ 0 atau jamKerja/upahPerJam ≤ 0.
// 4. Gunakan `try‑catch` di `main()` untuk membuat 1 objek tiap tipe & cetak gaji.
// 5. Tambahkan blok `finally` untuk menutup program dengan pesan “⏹  Selesai perhitungan”.

// ---

// ### 🧠 **Soal 3 – Modul Filter Buku (Modularisasi + List of Map + Function)**

// **Relevan ke:** Materi 10, 12

// **Deskripsi singkat**
// Buat modul pencari buku berdasarkan tahun terbit.

// ```dart
// List<Map<String, dynamic>> koleksiBuku = [
//   {'judul': 'Dart Basic', 'penulis': 'A', 'tahun': 2021},
//   {'judul': 'Flutter UI', 'penulis': 'B', 'tahun': 2022},
//   // ...
// ];

// // TODO: pisahkan fungsi ke luar main
// ```

// **Cara baca sintaks**

// * `List<Map<...>>` = array JSON sederhana.
// * Modularisasi → fungsi terpisah dari `main()`.

// **Tugas:**

// 1. Buat fungsi `filterByTahun(List<Map> list, int tahun)` → mengembalikan list berisi buku terbit **≥ tahun** argumen.
// 2. Fungsi tidak boleh print—hanya return list.
// 3. Buat fungsi `printBuku(List<Map> list)` untuk menampilkan judul & tahun.
// 4. Di `main()`, minta filter tahun 2022, tampilkan hasil, lalu tampilkan jumlah buku yang lolos.

// ---

// ### 🧠 **Soal 4 – Kasir CLI Mini‑Project (Class + Mixin + Exception)**

// **Relevan ke:** Materi 12, 15 + recap 9–11

// **Deskripsi singkat**
// Simulasi program kasir terminal: tambah item, tampilkan struk.

// ```dart
// mixin Formatter {
//   String formatRupiah(int nominal) => 'Rp ${nominal.toString()}';
// }

// class Item with Formatter {
//   // TODO: nama, harga, qty
// }

// class Kasir {
//   // TODO: List<Item>, total(), cetakStruk()
// }

// void main() {
//   // TODO: tambahkan 3 item, tampilkan struk
// }
// ```

// **Tugas:**

// 1. Gunakan mixin `Formatter` untuk metode `formatRupiah()`.
// 2. `Item` melempar Exception jika `harga <= 0` atau `qty <= 0`.
// 3. `Kasir.total()` menjumlahkan semua `(harga * qty)`.
// 4. `Kasir.cetakStruk()` menampilkan daftar item & total pakai `formatRupiah()`.

// ---
//
// ### 🧠 **Soal 5 – Analitik IPK Mahasiswa (Getter‑Setter + List<Object> + Polymorphism)**

// **Relevan ke:** Materi 13 (enkapsulasi), 14 (polymorphism)

// **Deskripsi singkat**
// Analisis data IPK dan status “aktif” mahasiswa.

// ```dart
// class Mahasiswa {
//   // TODO: _nama, _ipk
// }

// class MahasiswaAktif extends Mahasiswa {
//   // TODO: tambahkan semester
// }

// void main() {
//   // TODO: List<Mahasiswa> campur aktif & nonaktif
// }
// ```

// **Cara baca sintaks**

// * Polymorphism: `List<Mahasiswa>` bisa menyimpan `Mahasiswa` **&** `MahasiswaAktif`.

// **Tugas:**

// 1. `_ipk` private, setter harus menolak < 0 atau > 4, serta cetak warning.
// 2. `MahasiswaAktif` menambah `_semester` (private). Getter hanya baca.
// 3. Method `info()` (override) menampilkan nama, IPK, & semester (jika aktif).
// 4. Di `main()`, buat 2 mahasiswa biasa + 2 aktif, simpan di `List<Mahasiswa>`.
// 5. Loop list, panggil `info()`, lalu hitung rata‑rata IPK semua mahasiswa.

// ---

// Selamat mencoba! Tiap soal sudah menautkan konsep tepat dari Materi 9–15, lengkap dengan starter code dan instruksi detail.
// Jika sudah selesai, kirim jawabanmu—nanti kita bedah dan nilai bareng 🎯🚀//
