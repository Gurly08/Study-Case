// Okeee, paham sekarang Bagas! 🧠
// Jadi kamu **sudah punya template soal** seperti contoh **“Sistem Kursus Online”** itu, dan **ingin dibuatkan 5 soal baru** **(level Intermediate 3)** dengan **format soal seperti template tersebut**.
// Berarti tiap soal harus memuat:

// * Judul + tema soal
// * Deskripsi singkat
// * Cuplikan kode kerangka (`// TODO:`)
// * Tugas dalam bentuk poin (biasanya 5 langkah)

// Langsung nih, 5 soal sesuai tema Intermediate 3 seperti yang kamu minta:

// ---

// ### 🧠 **Soal 1 – Sistem Login Multi-Role (Mixin + Interface)**

// 📝 **Deskripsi Singkat:**
// Sistem memiliki berbagai jenis pengguna: Admin, Staff, dan Tamu. Semua pengguna wajib implementasi interface `Akses`, tapi hanya `Admin` dan `Staff` yang bisa melakukan `scanSidikJari()` lewat `mixin`.

// ```dart
// // abstract class Akses { void login(); }
// // mixin KeamananBiometrik { void scanSidikJari() => print("🔒 Autentikasi sidik jari..."); }
// // class Admin implements Akses with KeamananBiometrik { ... }
// // class Staff implements Akses with KeamananBiometrik { ... }
// // class Tamu implements Akses { ... }

// void main() {
//   // TODO: Buat instance dari ketiga user dan jalankan login + sidik jari bila tersedia
// }
// ```

// **Tugas:**

// 1. Buat interface `Akses` dengan method `login()`.
// 2. Buat `mixin KeamananBiometrik` dengan method `scanSidikJari()`.
// 3. Buat class `Admin`, `Staff`, dan `Tamu` sesuai hak aksesnya.
// 4. `Admin` dan `Staff` bisa login & autentikasi sidik jari, `Tamu` hanya login.
// 5. Di `main()`, buat masing-masing objek dan tampilkan aksi mereka.

// ---

// ### 🧠 **Soal 2 – Data Nilai Mahasiswa (Nested List + Looping Lanjutan)**

// 📝 **Deskripsi Singkat:**
// Diberikan data mahasiswa dan nilai per mata kuliah dalam bentuk `List<Map<String, dynamic>>`. Tugasmu adalah mencari dan mencetak mahasiswa dengan **nilai rata-rata tertinggi**.

// ```dart
// // List<Map<String, dynamic>> mahasiswa = [
// //   { "nama": "Rudi", "nilai": [80, 75, 90] },
// //   { "nama": "Tari", "nilai": [88, 92, 85] },
// // ];

// // TODO: hitung rata-rata tiap mahasiswa dan tampilkan siapa tertinggi

// void main() {
//   // TODO: proses dan cetak hasil
// }
// ```

// **Tugas:**

// 1. Siapkan struktur `List<Map>` berisi nama dan list nilai.
// 2. Hitung rata-rata setiap mahasiswa.
// 3. Simpan nama dan nilai rata-rata tertinggi.
// 4. Cetak output: `Mahasiswa terbaik: Tari (rata-rata: 88.3)`.
// 5. Gunakan `for`, atau `.map()` + `.reduce()`.

// ---

// ### 🧠 **Soal 3 – Validasi Format Kontak (Regex + Split)**

// 📝 **Deskripsi Singkat:**
// Dalam sistem CRM, data pelanggan disimpan dalam format:
// `"[CL-001] Nama: Raka | Email: raka@mail.com"`.
// Ekstrak ID, Nama, dan Email hanya jika valid (email pakai `@` dan `.`).

// ```dart
// // List<String> kontak = [
// //   "[CL-001] Nama: Raka | Email: raka@mail.com",
// //   "[CL-002] Nama: Yuni | Email: yunimail.com",
// // ];

// // TODO: Gunakan RegExp dan validasi email

// void main() {
//   // TODO: proses setiap kontak
// }
// ```

// **Tugas:**

// 1. Gunakan `RegExp` untuk ekstrak ID, nama, dan email.
// 2. Validasi hanya jika email mengandung `@` dan `.`.
// 3. Cetak kontak valid dalam format rapi.
// 4. Abaikan kontak tidak valid.
// 5. Gunakan `.firstMatch()`, `.group()`.

// ---

// ### 🧠 **Soal 4 – Simulasi Cek Server (Future + Exception)**

// 📝 **Deskripsi Singkat:**
// Buat fungsi `cekServer()` yang delay 2 detik. Jika nama server = "server\_maintenance", lempar exception. Tangani dengan try-catch dan tampilkan status koneksi.

// ```dart
// // Future<void> cekServer(String namaServer) async {
// //   // TODO: delay dan error jika server sedang maintenance
// // }

// void main() async {
//   // TODO: cek beberapa server dan tangani error
// }
// ```

// **Tugas:**

// 1. Buat fungsi async `cekServer(String)`.
// 2. Gunakan `Future.delayed(Duration(seconds: 2))`.
// 3. Jika nama server = "server\_maintenance", throw exception.
// 4. Tangani dengan try-catch di `main()`.
// 5. Cetak: `✅ Koneksi OK` atau `❌ Server maintenance`.

// ---

// ### 🧠 **Soal 5 – Inventaris Produk (Custom Class + Map\<String, Class>)**

// 📝 **Deskripsi Singkat:**
// Kelola data barang menggunakan class `Produk`. Barang disimpan dalam `Map<String, Produk>` dengan key ID. Tampilkan hanya produk dengan stok < 5.

// ```dart
// // class Produk {
// //   String nama;
// //   int stok;
// //   Produk(this.nama, this.stok);
// // }

// // Map<String, Produk> gudang = {
// //   "BR001": Produk("Kopi", 10),
// //   "BR002": Produk("Teh", 2),
// // };

// // TODO: tampilkan produk dengan stok < 5

// void main() {
//   // TODO: cetak data produk kritis
// }
// ```

// **Tugas:**//

// 1. Buat class `Produk` dengan nama dan stok.
// 2. Simpan produk dalam `Map<String, Produk>`.
// 3. Cek mana saja yang `stok < 5`.
// 4. Cetak hanya produk tersebut.
// 5. Gunakan `.entries` untuk iterasi map.

// ---

// Kalau sudah oke template-nya, nanti bisa dilanjut ke **soal level advanced**, atau bahkan bikin **versi kuis CLI** dari soal-soal ini. Mau dikerjain bareng atau kamu mau nyoba dulu, Bagas? 💪
