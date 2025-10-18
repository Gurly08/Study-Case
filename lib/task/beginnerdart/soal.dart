// **Berikut 5 Soal Latihan Praktis untuk 8 Materi Dart yang Sudah Dipelajari (Bisa Langsung Dicoba di DartPad):**

// ---

// ### **🎯 Soal 1: Variabel & Tipe Data (Materi 2 & 3)**
// **Tema**: Konversi Suhu  
// **Deskripsi**: Buat program yang mengkonversi suhu dari Celsius ke Fahrenheit.  
// **Contoh Pengerjaan**:
// ```dart
// void main() {
//   double celsius = 30.0;
//   double fahrenheit = (celsius * 9/5) + 32;
//   print('$celsius°C = $fahrenheit°F'); // Output: 30.0°C = 86.0°F
// }
// ```
// **Cara Baca Sintaks**:
// - `double` untuk bilangan desimal.
// - `print()` untuk menampilkan hasil.
// - `$variabel` untuk string interpolation.

// **Soal**:  
// Modifikasi kode di atas untuk:
// 1. Gunakan `final` untuk variabel `celsius`.
// 2. Tambahkan input `-5°C` dan tampilkan hasilnya.

// ---

// ### **🎯 Soal 2: Control Flow (Materi 3)**
// **Tema**: Cek Bilangan Ganjil/Genap  
// **Deskripsi**: Buat fungsi yang mengecek apakah bilangan ganjil atau genap.  
// **Contoh Pengerjaan**:
// ```dart
// void checkOddEven(int number) {
//   if (number % 2 == 0) {
//     print('$number adalah genap');
//   } else {
//     print('$number adalah ganjil');
//   }
// }

// void main() {
//   checkOddEven(7); // Output: 7 adalah ganjil
// }
// ```
// **Cara Baca Sintaks**:
// - `%` operator modulus (sisa bagi).
// - `if-else` untuk percabangan.

// **Soal**:  
// Tambahkan pengecekan untuk:
// 1. Angka `0` (output: "Angka nol").
// 2. Angka negatif (contoh: `-4` → "-4 adalah genap negatif").

// ---

// ### **🎯 Soal 3: Collections (Materi 5)**
// **Tema**: Operasi List  
// **Deskripsi**: Buat program yang menghitung rata-rata nilai dalam list.  
// **Contoh Pengerjaan**:
// ```dart
// void main() {
//   List<int> grades = [85, 90, 78, 92];
//   double average = grades.reduce((a, b) => a + b) / grades.length;
//   print('Rata-rata: $average'); // Output: Rata-rata: 86.25
// }
// ```
// **Cara Baca Sintaks**:
// - `reduce()` untuk menjumlahkan semua elemen.
// - `length` untuk panjang list.

// **Soal**:  
// 1. Tambahkan nilai `88` ke list.
// 2. Hitung nilai maksimum dan minimum menggunakan `grades.reduce()`.

// ---

// ### **🎯 Soal 4: Fungsi & Null Safety (Materi 4 & 7)**
// **Tema**: Handle Null Input  
// **Deskripsi**: Buat fungsi yang menerima input nullable dan beri default value.  
// **Contoh Pengerjaan**:
// ```dart
// String greetUser(String? name) {
//   return 'Halo, ${name ?? 'Pengguna'}!';
// }

// void main() {
//   print(greetUser(null));  // Output: Halo, Pengguna!
//   print(greetUser('Ayu')); // Output: Halo, Ayu!
// }
// ```
// **Cara Baca Sintaks**:
// - `??` untuk null coalescing.
// - Parameter `String?` boleh null.

// **Soal**:  
// Modifikasi fungsi untuk:
// 1. Tambahkan parameter `age` (nullable `int`).
// 2. Jika `age` null, tampilkan "Umur tidak diketahui".

// ---

// ### **🎯 Soal 5: Exception Handling (Materi 7)**
// **Tema**: Validasi Input  
// **Deskripsi**: Buat program yang memvalidasi input angka positif.  
// **Contoh Pengerjaan**:
// ```dart
  // void validateInput(dynamic input) {
  //   try {
  //     if (input is! int || input <= 0) {
  //       throw Exception('Input harus angka positif!');
  //     }
  //     print('Valid: $input');
  //   } catch (e) {
  //     print('Error: $e');
  //   }
  // }

// void main() {
//   validateInput(10);  // Output: Valid: 10
//   validateInput(-5);  // Output: Error: Exception: Input harus angka positif!
// }
// ```
// **Cara Baca Sintaks**:
// - `is!` untuk type check negatif.
// - `throw` untuk manual exception.

// **Soal**:  
// Tambahkan validasi untuk:
// 1. Input `0` (error: "Angka harus > 0").
// 2. Input `String` (error: "Harus angka").

// ---

// ### **🔗 Link Coba Langsung di DartPad**:
// Salin kode soal ke [DartPad](https://dartpad.dev/) untuk praktik langsung!

// **Tips**:
// 1. Gunakan `print()` untuk debug.
// 2. Experiment dengan modifikasi kecil.
// 3. Error? Cek pesan di console!

// Mau bahas solusi atau butuh soal tambahan? 😊