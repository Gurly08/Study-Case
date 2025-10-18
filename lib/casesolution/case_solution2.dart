//🧩 Studi Kasus 1: Data Kursus Online
// class Kursus {
//   String judul;
//   String instruktur;
//   int durasi; // dalam jam

//   Kursus(this.judul, this.instruktur, this.durasi);

//   void tampilkanInfo() {
//     print('📚 Kursus: $judul');
//     print('👨‍🏫 Instruktur: $instruktur');
//     print('🕒 Durasi: $durasi jam');
//     print('----------------------');
//   }
// }

// void main() {
//   var kursus1 = Kursus('Flutter Developer', 'Dimas Saputra', 40);
//   var kursus2 = Kursus('Data Analyst', 'Ayu Lestari', 30);

//   kursus1.tampilkanInfo();
//   kursus2.tampilkanInfo();
// }

//🧩 Studi Kasus 2: Data Produk Toko
// import 'package:intl/intl.dart';

// class Produk {
//   String nama;
//   String kategori;
//   int stok;
//   double harga;

//   Produk(this.nama, this.kategori, this.stok, this.harga);

//   void tampilkan() {
//     final formatter = NumberFormat.currency(
//       locale: 'id_ID',
//       symbol: 'Rp ',
//       decimalDigits: 0,
//     );

//     print('🛒 Produk: $nama');
//     print('📦 Kategori: $kategori');
//     print('📦 Stok: $stok unit');
//     print('💸 Harga: ${formatter.format(harga)}');
//     print('----------------------------');
//   }
//sama kaya nanda pak mukanye .jutek
//   @override
//   String toString() {
//     final formatter = NumberFormat.currency(
//       locale: 'id_ID',
//       symbol: 'Rp ',
//       decimalDigits: 0,
//     );
//     return 'Produk($nama, ${formatter.format(harga)})';
//   }
// }

// void main() {
//   var produk1 = Produk('Mouse Wireless', 'Elektronik', 25, 125000);
//   var produk2 = Produk('Botol Minum', 'Rumah Tangga', 50, 25000);

//   produk1.tampilkan();
//   produk2.tampilkan();

//   print('\nCoba print langsung objek:');
//   print(produk1);
// }

//🧩 Studi Kasus 3: Transaksi Penjualan Toko (List of Map)
// void tampilkanTransaksi(Map<String, dynamic> trx) {
//   var produk = trx['produk'];
//   var harga = trx['harga'];
//   var jumlah = trx['jumlah'];
//   var total = harga * jumlah;

//   print('🛍️ Produk: $produk');
//   print('💰 Harga: Rp ${harga}');
//   print('🔢 Jumlah: $jumlah');
//   print('📦 Total: Rp $total');
//   print('----------------------');
// }

// void main() {
//   List<Map<String, dynamic>> transaksi = [
//     {'produk': 'Nasi Goreng', 'harga': 15000, 'jumlah': 2},
//     {'produk': 'Es Teh', 'harga': 5000, 'jumlah': 3},
//     {'produk': 'Ayam Bakar', 'harga': 22000, 'jumlah': 1},
//   ];

//   num totalSemua = 0;
//   for (var trx in transaksi) {
//     tampilkanTransaksi(trx);
//     totalSemua += trx['harga'] * trx['jumlah'];
//   }

//   print('🧾 Total Keseluruhan: Rp $totalSemua');
// }

//🎯 Studi Kasus 4: Manajemen Daftar Produk Diskon
// class Produk {
//   String nama;
//   String kategori;
//   int harga;
//   double diskon; // persen, misal 0.1 = 10%

//   Produk(this.nama, this.kategori, this.harga, this.diskon);

//   void tampilkanInfo() {
//     int potongan = (harga * diskon).toInt();
//     int hargaDiskon = harga - potongan;

//     print('🛍️ Nama     : $nama');
//     print('📦 Kategori : $kategori');
//     print('💰 Harga Asli: Rp $harga');
//     print('🔻 Diskon   : ${diskon * 100}%');
//     print('💸 Setelah Diskon: Rp $hargaDiskon');
//     print('-------------------------------');
//   }
// }

// void main() {
//   List<Produk> daftarProduk = [
//     Produk('Headset Bluetooth', 'Elektronik', 200000, 0.2),
//     Produk('Kaos Polos', 'Fashion', 75000, 0.1),
//     Produk('Susu UHT 1L', 'Minuman', 18000, 0.05),
//   ];

//   for (var produk in daftarProduk) {
//     produk.tampilkanInfo();
//   }
// }

//🧩 Studi Kasus 5: Pengguna dengan Named Constructor
// class User {
//   String? nama;
//   int? usia;

//   User(this.nama, this.usia);

//   User.tamu() {
//     nama = 'Tamu';
//     usia = 0;
//   }

//   void tampilkan() {
//     print('👤 Nama: $nama, Usia: $usia');
//   }
// }

// void main() {
//   var user1 = User('Bagas', 25);
//   var user2 = User.tamu();

//   user1.tampilkan();
//   user2.tampilkan();
// }

//🧩 Studi Kasus 6: Cascade Notation pada Objek Buku
// class Buku {
//   String judul = '';
//   String penulis = '';
//   int halaman = 0;

//   void tampil() {
//     print('📚 $judul oleh $penulis - $halaman halaman');
//   }
// }

// void main() {
//   var buku = Buku()
//     ..judul = 'Pemrograman Dart'
//     ..penulis = 'Bagas Djunaedi'
//     ..halaman = 250
//     ..tampil();

//   // Digunakan agar tidak ada warning
//   print('📦 Buku "${buku.judul}" berhasil dicetak.');
// }

//🧩 Studi Kasus 7: Data Karyawan Aman (Getter & Setter)
// class Karyawan {
//   String _nama = '';
//   int _gaji = 0;

//   // Getter
//   String get nama => _nama;
//   int get gaji => _gaji;

//   // Setter
//   set nama(String value) {
//     if (value.isNotEmpty) {
//       _nama = value;
//     } else {
//       print('⚠️ Nama tidak boleh kosong!');
//     }
//   }

//   set gaji(int value) {
//     if (value >= 0) {
//       _gaji = value;
//     } else {
//       print('⚠️ Gaji tidak valid!');
//     }
//   }

//   void info() {
//     print('👤 Nama: $_nama, 💰 Gaji: Rp $_gaji');
//   }
// }

// void main() {
//   var karyawan = Karyawan();
//   karyawan.nama = 'Bagas';
//   karyawan.gaji = 7500000;
//   karyawan.info();

//   karyawan.nama = '';
//   karyawan.gaji = -5000;

//   karyawan.nama = 'Rasya';
//   karyawan.gaji = 5800000;
//   karyawan.info();
// }

//🧩 Studi Kasus 8: Akun Bank Aman
// class RekeningBank {
//   String _pemilik = '';
//   int _saldo = 0;

//   // Getter
//   int get saldo => _saldo;

//   // Setter
//   void setor(int nominal) {
//     if (nominal > 0) {
//       _saldo += nominal;
//       print('✅ Setor Rp $nominal sukses.');
//     } else {
//       print('❌ Nominal setor tidak valid.');
//     }
//   }

//   void tarik(int nominal) {
//     if (nominal > 0 && nominal <= _saldo) {
//       _saldo -= nominal;
//       print('✅ Tarik Rp $nominal sukses.');
//     } else {
//       print('❌ Tarik gagal. Dana tidak cukup atau nominal tidak valid.');
//     }
//   }

//   void info() {
//     print('👤 Pemilik: $_pemilik, 💰 Saldo: Rp $_saldo');
//   }

//   set pemilik(String val) => _pemilik = val;
// }

// void main() {
//   var akun = RekeningBank();
//   akun.pemilik = 'Bagas';
//   akun.setor(1000000);
//   akun.tarik(250000);
//   akun.tarik(10000000);
//   akun.setor(-500);
//   akun.info();
// }

//🧩 Studi Kasus 9: Orang & Mahasiswa
// class Orang {
//   String nama;

//   Orang(this.nama);

//   void perkenalan() {
//     print('Halo, saya $nama.');
//   }
// }

// class Mahasiswa extends Orang {
//   String jurusan;

//   Mahasiswa(String nama, this.jurusan) : super(nama);

//   @override
//   void perkenalan() {
//     print('Halo, saya $nama dari jurusan $jurusan.');
//   }
// }

// void main() {
//   var mhs = Mahasiswa('Bagas', 'Teknik Informatika');
//   mhs.perkenalan();
// }

//🧩 Studi Kasus 10: Kendaraan Umum
// class Kendaraan {
//   String merek = '';

//   void jalan() {
//     print('Kendaraan sedang berjalan...');
//   }
// }

// class Mobil extends Kendaraan {
//   int roda = 4;

//   @override
//   void jalan() {
//     print('🚗 Mobil $merek melaju di jalan raya dengan $roda roda.');
//   }
// }

// class Motor extends Kendaraan {
//   int roda = 2;

//   @override
//   void jalan() {
//     print('🏍️ Motor $merek melaju di gang kecil dengan $roda roda.');
//   }
// }

// void main() {
//   Mobil()
//     ..merek = 'Toyota Avanza'
//     ..jalan();

//   Motor()
//     ..merek = 'Kawasaki Ninja'
//     ..jalan();
// }

//🧩 Studi Kasus 11: Interface Hewan → Kucing, Anjing
// class Hewan {
//   void suara() {}
// }

// class Kucing implements Hewan {
//   @override
//   void suara() {
//     print('Meong~');
//   }
// }

// class Anjing implements Hewan {
//   @override
//   void suara() {
//     print('Guk guk!');
//   }
// }

// void main() {
//   Kucing kucing = Kucing();
//   Anjing anjing = Anjing();

//   kucing.suara();
//   anjing.suara();
// }

//🧩 Studi Kasus 12: Abstract Class → Pegawai Gaji Bulanan
// abstract class Pegawai {
//   String nama;
//   Pegawai(this.nama);

//   double hitungGaji(); // Harus diimplementasi anak class
// }

// class PegawaiTetap extends Pegawai {
//   double gajiBulanan;

//   PegawaiTetap(String nama, this.gajiBulanan) : super(nama);

//   @override
//   double hitungGaji() => gajiBulanan;
// }

// class PegawaiHarian extends Pegawai {
//   int jamKerja;
//   double upahPerJam;

//   PegawaiHarian(String nama, this.jamKerja, this.upahPerJam) : super(nama);

//   @override
//   double hitungGaji() => jamKerja * upahPerJam;
// }

// void main() {
//   var tetap = PegawaiTetap('Bagas', 4500000);
//   var harian = PegawaiHarian('Sarah', 120, 30000);

//   print('Gaji ${tetap.nama}: Rp ${tetap.hitungGaji().toInt()}');
//   print('Gaji ${harian.nama}: Rp ${harian.hitungGaji().toInt()}');
// }

//🧩 Studi Kasus 13: Mixin Suara ke Manusia
// mixin Suara {
//   void bicara() {
//     print('Saya bisa berbicara.');
//   }
// }

// class Manusia {
//   String nama;

//   Manusia(this.nama);
// }

// class Guru extends Manusia with Suara {
//   Guru(String nama) : super(nama);
// }

// void main() {
//   var guru = Guru('Pak Dedi');
//   print('Nama: ${guru.nama}');
//   guru.bicara();
// }

//🧩 Studi Kasus 13: Extension Method ke String
// extension StringExtension on String {
//   bool isHurufBesarAwal() {
//     if (this.isEmpty) return false;
//     return this[0] == this[0].toUpperCase();
//   }
// }

// void main() {
//   String nama1 = 'Bagas';
//   String nama2 = 'bagas';

//   print('$nama1 huruf besar di awal? ${nama1.isHurufBesarAwal()}');
//   print('$nama2 huruf besar di awal? ${nama2.isHurufBesarAwal()}');
// }

//📝 Studi Tambahan 14: Extension untuk int
// extension AngkaExtension on int {
//   bool isGenap() => this % 2 == 0;
// }

// void main() {
//   int angka = 10;
//   print('$angka adalah bilangan genap? ${angka.isGenap()}');
// }


//🧩 Studi Kasus 15: penerapan formatter di implementasi flutter menjadi variabel global
//Boleh dan sangat wajar kalau dalam satu file formatter.dart di folder utils, kamu punya lebih dari satu formatter — contoh: formatter uang dan formatter tanggal.

//Mereka punya fungsi yang sama: memformat data (uang, tanggal, angka).

//Asal tidak terlalu banyak atau tidak saling tumpang-tindih, maka boleh dijadikan satu file.

//Dart & Flutter tidak membatasi itu — ini soal pengelolaan proyek (clean architecture).
// lib/utils/formatter.dart
// import 'package:intl/intl.dart';

// // Formatter untuk mata uang Rupiah
// final currencyFormatter = NumberFormat.currency(
//   locale: 'id_ID',
//   symbol: 'Rp ',
//   decimalDigits: 0,
// );

// // Formatter untuk angka biasa (tanpa simbol mata uang)
// final numberFormatter = NumberFormat.decimalPattern('id_ID');

// // Formatter untuk tanggal (ex: 07 Juli 2025)
// final dateFormatter = DateFormat('dd MMMM yyyy', 'id_ID');

// // Formatter untuk waktu (ex: 19:00)
// final timeFormatter = DateFormat.Hm();

//case 16
// mixin HargaFormatter {
//   String formatHarga(int harga) => 'Rp $harga';
// }

// class Makanan with HargaFormatter {
//   String nama;
//   int harga;
//   int porsi;

//   Makanan(this.nama, this.harga, this.porsi) {
//     if (harga <= 0 || porsi <= 0) {
//       throw Exception('Harga dan porsi harus lebih dari 0');
//     }
//   }

//   void tampil() {
//     print('$nama ($porsi porsi): ${formatHarga(harga * porsi)}');
//   }
// }

// class NotaMakan with HargaFormatter {
//   List<Makanan> pesanan = [];

//   void tambahPesanan(Makanan makanan) {
//     pesanan.add(makanan);
//   }

//   int hitungTotal() {
//     return pesanan.fold(0, (t, m) => t + m.harga * m.porsi);
//   }

//   void cetakNota() {
//     print('--- Nota Makan ---');
//     for (var makanan in pesanan) {
//       makanan.tampil();
//     }
//     print('TOTAL: ${formatHarga(hitungTotal())}');
//     print('------------------');
//   }
// }

// void main() {
//   var nota = NotaMakan();

//   try {
//     nota.tambahPesanan(Makanan('Nasi Goreng', 20000, 2));
//     nota.tambahPesanan(Makanan('Es Teh Manis', 5000, 2));
//     nota.tambahPesanan(Makanan('Ayam Bakar', 25000, 1));
//   } catch (e) {
//     print('Error: $e');
//   }

//   nota.cetakNota();
// }
