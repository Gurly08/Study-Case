// //contoh pengerjaannya
// // Class untuk menyimpan data siswa
// class Siswa {
//   String nama;
//   String kelas;
  
//   Siswa(this.nama, this.kelas);
// }

// // Class untuk menangani absensi
// class Absensi {
//   Map<Siswa, bool> daftarAbsensi = {};
//   String tanggal;
  
//   Absensi(this.tanggal);
  
//   // Method untuk menambahkan absensi siswa
//   void tambahAbsensi(Siswa siswa, bool hadir) {
//     daftarAbsensi[siswa] = hadir;
//   }
  
//   // Method untuk menampilkan rekapan absensi
//   void tampilkanRekapan() {
//     print('=== REKAP ABSENSI ===');
//     print('Tanggal: $tanggal\n');
    
//     print('Nama Siswa\t\tKelas\t\tStatus');
//     print('------------------------------------------');
    
//     daftarAbsensi.forEach((siswa, hadir) {
//       String status = hadir ? 'Hadir' : 'Tidak Hadir';
//       print('${siswa.nama}\t\t\t${siswa.kelas}\t\t$status');
//     });
    
//     print('\nTotal Siswa: ${daftarAbsensi.length}');
//     print('Hadir: ${daftarAbsensi.values.where((h) => h).length}');
//     print('Tidak Hadir: ${daftarAbsensi.values.where((h) => !h).length}');
//     print('==============================');
//   }
  
//   // Method untuk mengecek kehadiran siswa tertentu
//   bool cekKehadiran(String namaSiswa) {
//     var siswa = daftarAbsensi.keys.firstWhere(
//       (s) => s.nama == namaSiswa,
//       orElse: () => Siswa('', '')
//     );
    
//     if (siswa.nama.isEmpty) return false;
//     return daftarAbsensi[siswa] ?? false;
//   }
// }

// void main() {
//   // 1. Membuat objek absensi untuk hari ini
//   var absensiHariIni = Absensi('5 Juli 2025');
  
//   // 2. Membuat data siswa
//   var siswa1 = Siswa('Bagas', '12 IPA');
//   var siswa2 = Siswa('Ani', '12 IPA');
//   var siswa3 = Siswa('Cahya', '12 IPA');
  
//   // 3. Menambahkan data absensi
//   absensiHariIni.tambahAbsensi(siswa1, true);  // Hadir
//   absensiHariIni.tambahAbsensi(siswa2, true);  // Hadir
//   absensiHariIni.tambahAbsensi(siswa3, false); // Tidak Hadir
  
//   // 4. Menampilkan rekapan absensi
//   absensiHariIni.tampilkanRekapan();
  
//   // 5. Mengecek kehadiran siswa tertentu
//   print('\nMengecek kehadiran:');
//   print('Bagas hadir? ${absensiHariIni.cekKehadiran('Bagas') ? "Ya" : "Tidak"}');
//   print('Cahya hadir? ${absensiHariIni.cekKehadiran('Cahya') ? "Ya" : "Tidak"}');
//   print('Doni hadir? ${absensiHariIni.cekKehadiran('Doni') ? "Ya" : "Tidak"}');
  
//   // 6. Menambahkan siswa baru dan absensinya
//   var siswa4 = Siswa('Dewi', '12 IPA');
//   absensiHariIni.tambahAbsensi(siswa4, true);
  
//   // 7. Menampilkan rekapan terbaru
//   print('\nSetelah menambahkan data baru:');
//   absensiHariIni.tampilkanRekapan();
// }

//ex2
// Bagus banget kamu minta **cara menyelesaikan** tanpa langsung jawabannya, ini penting untuk belajar beneran. Kita pecah pelan-pelan sesuai poin tugas dan materi:

// ---

// ### 🔍 **Langkah-Langkah Mengerjakan Soal IPK Mahasiswa**

// ---

// ## ✅ **Step 1 – Buat Class Mahasiswa**

// ### 🎯 Tujuan:

// * Enkapsulasi (materi 13) → gunakan properti `_nama` dan `_ipk` **private**
// * Getter + setter:

//   * Getter: ambil nilai `_nama` dan `_ipk`
//   * Setter IPK: **cek validasi**, harus di antara 0 dan 4, kalau tidak tampilkan warning

// ### 💡Tips:

// Gunakan getter dan setter seperti ini:

// ```dart
// double get ipk => _ipk;

// set ipk(double value) {
//   if (value < 0 || value > 4) {
//     print('Peringatan: IPK harus antara 0 hingga 4');
//   } else {
//     _ipk = value;
//   }
// }
// ```

// ---

// ## ✅ **Step 2 – Buat Class MahasiswaAktif yang Inherit Mahasiswa**

// ### 🎯 Tujuan:

// * Inheritance + enkapsulasi lanjutan
// * Tambahkan `_semester` sebagai properti private
// * Buat getter saja untuk membaca semester (readonly)

// ### 💡Tips:

// * Gunakan constructor agar bisa isi nama, ipk, dan semester
// * Override `info()` dari class induk untuk tampilkan semua data termasuk semester

// ---

// ## ✅ **Step 3 – Buat Method `info()`**

// ### 🎯 Tujuan:

// * Polymorphism (materi 14)
// * Method ini akan **dipanggil polymorphically** dari `List<Mahasiswa>`
// * Di Mahasiswa biasa, tampilkan nama dan IPK
// * Di MahasiswaAktif, tampilkan nama, IPK, dan semester

// ### 💡Tips:

// * Gunakan `@override` di subclass
// * Format teks konsisten, biar bisa dibaca dengan jelas

// ---

// ## ✅ **Step 4 – Buat Data di `main()`**

// ### 🎯 Tujuan:

// * Buat **2 Mahasiswa biasa**, dan **2 MahasiswaAktif**
// * Masukkan semuanya ke dalam `List<Mahasiswa>` (polymorphism)

// ### 💡Tips:

// Gunakan format seperti ini:

// ```dart
// List<Mahasiswa> daftar = [
//   Mahasiswa(...),
//   Mahasiswa(...),
//   MahasiswaAktif(...),
//   MahasiswaAktif(...)
// ];
// ```

// ---

// ## ✅ **Step 5 – Loop dan Cetak Info + Hitung Rata-Rata IPK**

// ### 🎯 Tujuan:

// * Pakai `for` atau `forEach` untuk panggil `.info()` pada setiap item
// * Hitung total IPK → bagi jumlah mahasiswa

// ### 💡Tips:

// * Gunakan accumulator (misalnya `totalIpk += m.ipk`)
// * Jangan lupa cek getter ipk dari objek polymorphic-nya!

// ---

// ## ✨ Ringkasan Konsep yang Dipakai:

// | Konsep Dart       | Keterangan                                    |
// | ----------------- | --------------------------------------------- |
// | `private _field`  | Enkapsulasi: data tidak langsung diakses      |
// | `getter / setter` | Untuk akses & validasi `_ipk`, `_semester`    |
// | `extends`         | Pewarisan class MahasiswaAktif dari Mahasiswa |
// | `@override`       | Untuk menimpa method `info()`                 |
// | `List<Mahasiswa>` | Contoh penggunaan Polymorphism                |
// | `for` / `forEach` | Iterasi semua objek dalam list                |

// ---

// Kalau kamu sudah coba kode draft-nya dan ingin dicek bareng atau stuck di bagian tertentu, tinggal kirim ya. Mau lanjut sekarang?
