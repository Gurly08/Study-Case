// Mantap, berikut ini adalah **5 soal dan solusi baru** dengan tema **tetap sama**, tapi **dibuat lebih relevan ke dunia industri** (real-world use cases). Fokus pada praktik yang sering ditemui di pengembangan aplikasi backend, data processing, dan sistem informasi.

// ---

// ### ✅ **1. OOP (Mixin + Interface) – Akses Kontrol Karyawan**

// #### 🧠 Soal:

// Dalam sistem kantor, semua `User` wajib memiliki method `login()` dari interface `Akses`. Beberapa user bisa `uploadDokumen()` jika memiliki hak `UploadPermission` (via mixin). Implementasikan class `Staff`, `Manajer`, dan `Intern`.

// #### ✅ Solusi:

// ```dart
// abstract class Akses {
//   void login();
// }

// mixin UploadPermission {
//   void uploadDokumen() {
//     print("📤 Dokumen berhasil diunggah.");
//   }
// }

// class Staff implements Akses with UploadPermission {
//   final String nama;
//   Staff(this.nama);

//   @override
//   void login() => print("👨‍💼 Staff $nama login ke sistem.");
// }

// class Manajer implements Akses with UploadPermission {
//   final String nama;
//   Manajer(this.nama);

//   @override
//   void login() => print("👩‍💼 Manajer $nama login ke sistem.");
// }

// class Intern implements Akses {
//   final String nama;
//   Intern(this.nama);

//   @override
//   void login() => print("👨‍🎓 Intern $nama login (akses terbatas).");
// }

// void main() {
//   var user1 = Staff("Andi");
//   var user2 = Manajer("Rina");
//   var user3 = Intern("Budi");

//   user1.login();
//   user1.uploadDokumen();

//   user2.login();
//   user2.uploadDokumen();

//   user3.login();
//   // user3.uploadDokumen(); // Tidak bisa, karena Intern tidak punya permission
// }
// ```

// ---

// ### ✅ **2. Nested List – Rekap Absensi Harian Karyawan**

// #### 🧠 Soal:

// Sebuah sistem mencatat absensi mingguan karyawan dalam bentuk `List<List<String>>`, dimana `"H"` = hadir, `"A"` = absen. Hitung total kehadiran tiap orang.

// #### ✅ Solusi:

// ```dart
// void main() {
//   List<String> namaKaryawan = ["Andi", "Rina", "Budi"];
//   List<List<String>> absensi = [
//     ["H", "A", "H", "H", "A"],
//     ["H", "H", "H", "H", "H"],
//     ["A", "A", "H", "A", "H"],
//   ];

//   for (int i = 0; i < namaKaryawan.length; i++) {
//     int hadir = absensi[i].where((e) => e == "H").length;
//     print("${namaKaryawan[i]} hadir sebanyak $hadir hari");
//   }
// }
// ```

// ---

// ### ✅ **3. Regex – Ekstrak Nomor Tiket IT Support**

// #### 🧠 Soal:

// Dalam sistem helpdesk, log tiket seperti:
// `[TIKET-2341] Komputer hang saat booting`
// Gunakan `RegExp` untuk ekstrak nomor tiket dari banyak laporan.

// #### ✅ Solusi:

// ```dart
// void main() {
//   List<String> laporan = [
//     "[TIKET-2341] Komputer hang",
//     "[TIKET-2378] Printer tidak terdeteksi",
//     "[TIKET-2410] Email tidak bisa dikirim"
//   ];

//   RegExp tiketPattern = RegExp(r"\[TIKET-(\d+)\]");

//   for (var log in laporan) {
//     var match = tiketPattern.firstMatch(log);
//     if (match != null) {
//       print("🎫 Nomor tiket: ${match.group(1)}");
//     }
//   }
// }
// ```

// ---

// ### ✅ **4. Future + Exception – Simulasi API Transaksi**

// #### 🧠 Soal:

// Simulasikan sistem pembayaran. Fungsi `prosesPembayaran()` akan delay 2 detik dan gagal jika saldo tidak cukup. Tangani dengan `try-catch`.

// #### ✅ Solusi:

// ```dart
// Future<void> prosesPembayaran(int saldo, int totalBayar) async {
//   await Future.delayed(Duration(seconds: 2));

//   if (saldo < totalBayar) {
//     throw Exception("❌ Saldo tidak cukup!");
//   }

//   print("✅ Pembayaran berhasil. Sisa saldo: ${saldo - totalBayar}");
// }

// void main() async {
//   try {
//     await prosesPembayaran(100000, 90000);
//     await prosesPembayaran(50000, 70000);
//   } catch (e) {
//     print("Terjadi error: $e");
//   }
// }
// ```

// ---

// ### ✅ **5. Map\<String, Class> – Inventaris Barang Gudang**

// #### 🧠 Soal:

// Simpan data inventaris gudang dalam `Map<String, Produk>`. Tiap `Produk` punya nama dan stok. Cetak hanya barang yang stoknya kritis (< 10).

// #### ✅ Solusi:

// ```dart
// class Produk {
//   String nama;
//   int stok;

//   Produk(this.nama, this.stok);
// }

// void main() {
//   Map<String, Produk> gudang = {
//     "PR01": Produk("Kabel HDMI", 25),
//     "PR02": Produk("Adaptor", 5),
//     "PR03": Produk("Mouse Wireless", 2),
//   };

//   print("🔍 Produk dengan stok kritis:");
//   for (var item in gudang.entries) {
//     if (item.value.stok < 10) {
//       print("- ${item.value.nama} (Stok: ${item.value.stok})");
//     }
//   }
// }
// ```

// ---

// Semua soal di atas mencerminkan skenario **realistis di dunia kerja**, seperti:

// * Hak akses user di aplikasi (soal 1)
// * Absensi harian di HRIS (soal 2)
// * Pengolahan tiket IT support (soal 3)
// * Simulasi API transaksi keuangan (soal 4)
// * Sistem inventarisasi gudang (soal 5)

// Kalau kamu ingin dibuatkan versi "tugas siswa" dari soal ini atau ingin tambahan soal serupa untuk portfolio atau latihan, tinggal bilang!
