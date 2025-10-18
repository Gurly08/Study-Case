// Siap banget, Bagas! Kamu udah layak naik ke **Intermediate Track - Bagian 1**, yaitu fokus ke:

// > 🔹 **Class & Object**
// > 🔹 **Pemanfaatan Fungsi Lebih Lanjut**
// > 🔹 **Pengelolaan Data Lebih Kompleks (List of Map, dst.)**
// > 🔹 **Simulasi Kondisi Dunia Nyata (mini aplikasi konsol)**

// ---

// ## 🧠 **Berikut 5 Soal Dart Intermediate (Bagian 1)**

// Setiap soal dilengkapi:

// * Tema dan deskripsi
// * Contoh pengerjaan (kalau perlu)
// * Cara baca sintaks (jika baru)
// * Instruksi pengerjaan **yang harus kamu isi sendiri**

// ---

// ### ✏️ **Soal 1: Class Dasar – Data Mahasiswa**

// **Tema**: Menyimpan dan menampilkan info mahasiswa dengan class.

// #### 🧾 Deskripsi:

// Buatlah class bernama `Mahasiswa` yang menyimpan:

// * `nama` (String)
// * `nim` (String)
// * `ipk` (double)

// #### 🧪 Contoh Output:

// ```
// Nama: Bagas
// NIM: 123456
// IPK: 3.75
// ```

// #### 🎯 Tugas:

// 1. Buat class `Mahasiswa` dengan konstruktor.
// 2. Buat fungsi `tampilkanInfo()` di dalam class.
// 3. Di `main()`, buat minimal 2 objek Mahasiswa dan tampilkan datanya.

// #### 📌 Tips:

// * Gunakan method `void tampilkanInfo() { ... }` di class.
// * Bisa pakai string interpolation seperti `print('Nama: $nama');`

// ---

// ### ✏️ **Soal 2: List of Object – Daftar Buku**

// **Tema**: Menyimpan banyak data dalam list of object.

// #### 🧾 Deskripsi:

// Kamu ingin menyimpan daftar buku. Tiap buku punya:

// * `judul` (String)
// * `penulis` (String)
// * `tahunTerbit` (int)

// #### 🎯 Tugas:

// 1. Buat class `Buku` dengan atribut di atas.
// 2. Buat list `List<Buku> daftarBuku` dan isi minimal 3 data.
// 3. Loop data dan cetak semua informasi tiap buku dengan format:

// ```
// Judul: Atomic Habits
// Penulis: James Clear
// Tahun: 2018
// ```

// #### 📌 Tips:

// * Gunakan `for (var buku in daftarBuku)` untuk iterasi.

// ---

// ### ✏️ **Soal 3: Constructor dengan Validasi**

// **Tema**: Validasi nilai saat objek dibuat.

// #### 🧾 Deskripsi:

// Masih di class `Mahasiswa`, sekarang tambahkan validasi:

// * Jika IPK lebih dari 4.0, tampilkan pesan error.
// * Jika IPK < 0.0, tampilkan pesan error juga.

// #### 🎯 Tugas:

// 1. Tambahkan validasi di constructor `Mahasiswa`.
// 2. Gunakan `throw Exception(...)` jika nilai tidak valid.

// #### 📌 Contoh:

// ```dart
// if (ipk > 4.0 || ipk < 0.0) {
//   throw Exception('IPK tidak valid!');
// }
// ```

// ---

// ### ✏️ **Soal 4: Fungsi yang Mengembalikan Objek**

// **Tema**: Buat fungsi yang mengembalikan class.

// #### 🧾 Deskripsi:

// Kamu ingin membuat fungsi `buatMahasiswa()` yang menerima input dan mengembalikan objek `Mahasiswa`.

// #### 🎯 Tugas:

// 1. Buat fungsi `Mahasiswa buatMahasiswa(String nama, String nim, double ipk)`
// 2. Di `main()`, panggil fungsi itu untuk membuat 2 mahasiswa.

// #### 📌 Tips:

// * Ini melatih kamu pakai `return Mahasiswa(...)` di fungsi.
// * Fungsi bisa dipanggil seperti `var m1 = buatMahasiswa('Bagas', '123', 3.5);`

// ---

// ### ✏️ **Soal 5: List of Map – Daftar Transaksi**

// **Tema**: Menyimpan banyak transaksi sederhana.

// #### 🧾 Deskripsi:

// Simulasikan data transaksi belanja dengan `List<Map<String, dynamic>>`. Setiap transaksi memiliki:

// * `produk`: nama barang
// * `harga`: harga satuan
// * `jumlah`: jumlah beli

// #### 🎯 Tugas:

// 1. Buat List berisi minimal 3 transaksi.
// 2. Tampilkan semua data + total per item (`harga * jumlah`)
// 3. Hitung total seluruh transaksi.

// #### 📌 Contoh Output:

// ```
// Produk: Kopi
// Harga: 10000
// Jumlah: 2
// Total: 20000
// ---
// Total Semua Transaksi: 50000
// ```

// ---

// Kamu bisa langsung kerjakan di DartPad atau lokal. Setelah selesai, kirim jawabanmu dan aku akan bantu koreksi dan beri nilai & pembahasan tiap soal.

// Kalau ada bagian yang kamu bingung, tinggal bilang aja ya! Siap kerjakan? 😄
