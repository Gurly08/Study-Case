// Berikut 5 **soal latihan lanjutan Dart** yang masih sesuai dengan materi yang sudah kamu pelajari. Masing-masing dilengkapi:

// ✅ Tema dan deskripsi
// ✅ Contoh pengerjaan awal
// ✅ Cara baca sintaks
// ✅ Instruksi soal untuk kamu kerjakan

// ---

// ### 🧠 **Soal 1: Kombinasi List & Fungsi (Materi 4, 5, 8)**

// **Tema**: Menampilkan daftar nilai dan menghitung rata-rata

// **Deskripsi**: Buat program untuk menampilkan nilai siswa dan menghitung rata-ratanya.

// **Contoh Pengerjaan**:

// ```dart
// void main() {
//   List<int> nilai = [80, 90, 75, 85];

//   for (int i = 0; i < nilai.length; i++) {
//     print('Nilai ke-${i + 1}: ${nilai[i]}');
//   }
// }
// ```

// **Cara Baca Sintaks**:

// * `List<int>` adalah list yang hanya berisi integer.
// * `for` digunakan untuk menelusuri isi list.

// **Soal**:

// 1. Tambahkan fungsi `hitungRataRata(List<int> data)` untuk menghitung rata-rata nilai.
// 2. Panggil fungsi tersebut dari `main()` dan tampilkan hasilnya.

// ---

// ### 🧠 **Soal 2: Null Safety & Percabangan (Materi 3, 5)**

// **Tema**: Menampilkan nama dan status kehadiran

// **Deskripsi**: Buat program untuk menampilkan nama siswa dan status hadir/tidak hadir.

// **Contoh Pengerjaan**:

// ```dart
// void main() {
//   String? nama = null;

//   print('Nama: ${nama ?? 'Belum diisi'}');
// }
// ```

// **Cara Baca Sintaks**:

// * `??` akan menampilkan nilai default jika variabel null.
// * `String?` artinya variabel bisa null.

// **Soal**:

// 1. Tambahkan variabel `bool? isHadir`.
// 2. Jika `isHadir == true`, tampilkan "Status: Hadir", jika false = "Tidak Hadir", jika null = "Belum Absen".

// ---

// ### 🧠 **Soal 3: Fungsi & Map (Materi 4, 8)**

// **Tema**: Menampilkan data user dari Map

// **Deskripsi**: Buat program yang menerima `Map` berisi info user, lalu menampilkannya lewat fungsi.

// **Contoh Pengerjaan**:

// ```dart
// void main() {
//   Map<String, dynamic> user = {
//     'nama': 'Bagas',
//     'usia': 25,
//   };
// }
// ```

// **Cara Baca Sintaks**:

// * `Map<String, dynamic>` artinya key berupa `String`, value bisa tipe apa saja.

// **Soal**:

// 1. Buat fungsi `tampilkanUser(Map<String, dynamic> user)`
// 2. Cetak isi dari `nama` dan `usia`
// 3. Tambahkan key baru `"email"` dan cetak juga

// ---

// ### 🧠 **Soal 4: Async-Await + Validasi (Materi 6, 7)**

// **Tema**: Simulasi cek pembayaran

// **Deskripsi**: Buat fungsi async yang menerima nominal, lalu menunda dan mencetak status.

// **Contoh Pengerjaan**:

// ```dart
// Future<void> cekBayar(int? jumlah) async {
//   if (jumlah == null) {
//     print('Jumlah belum diisi');
//     return;
//   }
// }
// ```

// **Cara Baca Sintaks**:

// * `async` memungkinkan `await` digunakan di dalamnya.
// * `await Future.delayed(...)` bisa digunakan untuk delay simulasi.

// **Soal**:

// 1. Jika `jumlah <= 0`, tampilkan "Jumlah tidak valid"
// 2. Jika valid, delay 2 detik lalu cetak "Pembayaran sukses: Rp\[jumlah]"

// ---

// ### 🧠 **Soal 5: Penggunaan Set & Perulangan (Materi 5, 8)**

// **Tema**: Mencetak daftar hobi unik

// **Deskripsi**: Gunakan `Set<String>` untuk menyimpan daftar hobi dan tampilkan satu per satu.

// **Contoh Pengerjaan**:

// ```dart
// void main() {
//   Set<String> hobi = {'Membaca', 'Menulis', 'Memasak'};
// }
// ```

// **Cara Baca Sintaks**:

// * `Set` tidak mengizinkan data duplikat.
// * Bisa di-loop dengan `for-in`.

// **Soal**:

// 1. Tambahkan hobi `'Membaca'` dan `'Olahraga'` ke dalam set.
// 2. Gunakan `for-in` untuk menampilkan seluruh hobi dalam format `- [nama hobi]`.

// ---

// Kalau kamu sudah kerjakan dan ingin dikoreksi, tinggal kirim saja jawabannya ke sini ya!
// Mau aku buatin versi PDF-nya juga sekarang?
