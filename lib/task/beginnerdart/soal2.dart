// Berikut 5 **soal latihan praktis Dart** yang relevan dengan 8 materi yang sudah kamu pelajari. Masing-masing dilengkapi **tema, contoh pengerjaan, cara baca sintaks, dan instruksi modifikasi kode**.

// ---

// ### **🎯 Soal 1: Struktur Program & Tipe Data (Materi 1, 2, 3)**

// **Tema**: Info Data Diri
// **Deskripsi**: Buat program yang menyimpan dan menampilkan informasi pribadi.
// **Contoh Pengerjaan**:

// ```dart
// void main() {
//   final String nama = 'Bagas';
//   int umur = 25;
//   double tinggi = 170.5;
//   bool isPelajar = false;

//   print('Nama: $nama');
//   print('Umur: $umur tahun');
//   print('Tinggi: $tinggi cm');
//   print('Pelajar? $isPelajar');
// }
// ```

// **Cara Baca Sintaks**:

// * `final` artinya nilai tidak bisa diubah setelah diinisialisasi.
// * `bool` menyimpan nilai `true/false`.

// **Soal**:

// 1. Tambahkan satu variabel `String? hobi` dengan nilai null.
// 2. Gunakan null-aware operator (`??`) untuk menampilkan `"Tidak ada hobi"` jika null.

// ---

// ### **🎯 Soal 2: Operator & Control Flow (Materi 3 & 5)**

// **Tema**: Penilaian Ujian
// **Deskripsi**: Buat program yang menilai hasil ujian berdasarkan skor.
// **Contoh Pengerjaan**:

// ```dart
// void main() {
//   int skor = 75;

//   if (skor >= 80) {
//     print('Lulus dengan nilai A');
//   } else if (skor >= 60) {
//     print('Lulus dengan nilai B');
//   } else {
//     print('Tidak lulus');
//   }
// }
// ```

// **Cara Baca Sintaks**:

// * `if-else` digunakan untuk percabangan logika.
// * Operator `>=` membandingkan lebih dari atau sama dengan.

// **Soal**:

// 1. Tambahkan pengecekan skor < 40 untuk menampilkan "Perlu remedial".
// 2. Jika `skor == null`, tampilkan "Skor belum diisi" menggunakan null-aware operator.

// ---

// ### **🎯 Soal 3: Collections & Fungsi (Materi 5 & 4)**

// **Tema**: Pengelompokan Barang
// **Deskripsi**: Gunakan `Map` untuk menyimpan dan menampilkan data produk.
// **Contoh Pengerjaan**:

// ```dart
// void main() {
//   Map<String, int> stok = {
//     'Buku': 12,
//     'Pulpen': 20,
//     'Penghapus': 5,
//   };

//   stok.forEach((key, value) {
//     print('$key: $value pcs');
//   });
// }
// ```

// **Cara Baca Sintaks**:

// * `Map<K, V>` menyimpan data pasangan key dan value.
// * `.forEach()` digunakan untuk iterasi.

// **Soal**:

// 1. Tambahkan fungsi `printStok()` untuk mencetak isi Map.
// 2. Tambahkan 1 produk baru ke Map dan panggil fungsi `printStok()`.

// ---

// ### **🎯 Soal 4: Fungsi, Null Safety & Async (Materi 4 & 6)**

// **Tema**: Cek Login
// **Deskripsi**: Buat fungsi yang menerima username & password. Jika null, beri pesan error.
// **Contoh Pengerjaan**:

// ```dart
// void login(String? username, String? password) {
//   if (username == null || password == null) {
//     print('Username atau password tidak boleh kosong');
//     return;
//   }
//   print('Login berhasil sebagai $username');
// }

// void main() {
//   login(null, '1234');
// }
// ```

// **Cara Baca Sintaks**:

// * `||` artinya "atau".
// * `return` menghentikan eksekusi fungsi lebih awal.

// **Soal**:

// 1. Ubah fungsi jadi `Future<void>` dan gunakan `async`.
// 2. Tambahkan delay 1 detik sebelum mencetak pesan sukses (gunakan `await Future.delayed`).

// ---

// ### **🎯 Soal 5: Exception Handling & Input Validasi (Materi 7)**

// **Tema**: Validasi Umur
// **Deskripsi**: Buat program yang memvalidasi input umur.
// **Contoh Pengerjaan**:

// ```dart
// void validateAge(dynamic input) {
//   try {
//     if (input is! int || input < 0) {
//       throw Exception('Umur tidak valid!');
//     }
//     print('Umur valid: $input tahun');
//   } catch (e) {
//     print('Error: $e');
//   }
// }

// void main() {
//   validateAge(-3); // Error
// }
// ```

// **Cara Baca Sintaks**:

// * `try-catch` menangkap kesalahan.
// * `throw` memunculkan exception.

// **Soal**:

// 1. Tambahkan pengecekan jika `input == 0`, beri error: `"Umur tidak boleh nol"`.
// 2. Tambahkan pengecekan jika `input > 150`, beri error: `"Umur tidak masuk akal"`.

// ---

// Jika kamu butuh versi yang bisa langsung dicoba di [DartPad](https://dartpad.dev), tinggal bilang, nanti aku buatkan link langsungnya. Mau lanjut ke latihan lainnya?
