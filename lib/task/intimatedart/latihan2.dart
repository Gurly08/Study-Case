 //soal1
 //soal1
 // import 'package:intl/intl.dart';

// class Barang {
//   String _nama = '';
//   int _stok = 0;
//   int _harga = 0;
//   String _kategori = '';

//   Barang(String nama, String kategori, int stok, int harga) {
//     this.nama = nama;
//     this.stok = stok;
//     this.harga = harga;
//     this.kategori = kategori;
//   }

//   // TODO: buat getter & setter dengan validasi
//   String get nama => _nama;
//   String get kategori => _kategori;
//   int get stok => _stok;
//   int get harga => _harga;

//   set nama(String value) {
//     if (value.isEmpty) {
//       throw Exception('Nama Tidak Boleh Kosong!');
//     }
//     _nama = value;
//   }

//   set kategori(String value) {
//     if (value.isEmpty) {
//       throw Exception('Kategori Tidak Boleh Kosong');
//     }
//     _kategori = value;
//   }

//   set stok(int value) {
//     if (value < 0) {
//       throw Exception('Stok Tidak Boleh 0');
//     }
//     _stok = value;
//   }

//   set harga(int value) {
//     if (value < 0) {
//       throw Exception('Harga Tidak Boleh 0');
//     }
//     _harga = value;
//   }

//   void printInfo() {
//     print('🛒 Produk: $nama');
//     print('📦 Kategori: $kategori');
//     print('📦 Stok: $stok unit');
//     print('💸 Harga: ${formatter.format(harga)}');
//     print('Total Nilai: ${formatter.format(_stok * _harga)}');
//     print('----------------------------');
//   }
// }

// final formatter = NumberFormat.currency(
//       locale: 'id_ID',
//       symbol: 'Rp ',
//       decimalDigits: 0,
//     );

// void main() {
//   var barang1 = Barang('Buku', 'Alat Tulis', 10, 5000);
//   var barang2 = Barang('Pulpen', 'Alat Tulis', 20, 3000);
//   var barang3 = Barang('Penghapus', 'Alat Tulis', 15, 1500);

//   List<Barang> daftar = [barang1, barang2, barang3];

//   int totalStok = 0;
//   int totalNilai = 0;

//   for (var item in daftar) {
//     item.printInfo();
//     totalStok += item.stok;
//     totalNilai += item.stok * item.harga;
//   }

//   print('Total Semua Stok Barang: $totalStok unit');
//   print('Total Nilai Persediaan: ${formatter.format(totalNilai)}');
// }

//soal2
// import 'package:intl/intl.dart';
// abstract class Karyawan {
//   String nama;
//   Karyawan(this.nama);
//   double hitungGaji();
// }

// class KaryawanTetap extends Karyawan {
//   // TODO
//   double gajiPokok;

//   KaryawanTetap(String nama, this.gajiPokok) : super(nama){
//     if (gajiPokok <= 0) {
//       throw Exception('Penginputan Gaji Tidak Boleh Nol!');
//     }
//   }

//   @override
//   double hitungGaji() => gajiPokok;
// }//

// class KaryawanFreelance extends Karyawan {
//   // TODO
//   int jamKerja;
//   double upahPerjam;

//   KaryawanFreelance(String nama, this.jamKerja, this.upahPerjam) :  super(nama) {
//     if (jamKerja <= 0 || upahPerjam <= 0) {
//       throw Exception('Penginputan Tidak Boleh Nol!');
//     }
//   }

//   @override
//   double hitungGaji() => jamKerja * upahPerjam;
// }

// final formatter = NumberFormat.currency(
//       locale: 'id_ID',
//       symbol: 'Rp ',
//       decimalDigits: 0,
//     );

// void main() {
//   // TODO: uji dengan try‑catch
//   try {
//     var tetap = KaryawanTetap('Bagas Djunaedi', 6300000);
//     print('Nama: ${tetap.nama}');
//     print('Jenis Karyawan: Tetap');
//     print('Gaji: ${formatter.format(tetap.hitungGaji())}');
//   } catch (e) {
//     print('Error: $e');
//   }finally{
//     print('⏹  Selesai perhitungan');
//     print('=======================');
//   }

//   try {
//     var freelance = KaryawanFreelance('Sandi Harianto', 180, 27900);
//     print('Nama: ${freelance.nama}');
//     print('Jenis Karyawan: External');
//     print('Gaji: ${formatter.format(freelance.hitungGaji())}');
//   } catch (e) {
//     print('Error: $e');
//   }finally{
//     print('⏹  Selesai perhitungan');
//   }

// }

//soal3
// List<Map<String, dynamic>> koleksiBuku = [
//   {'judul': 'Dart Basic', 'penulis': 'A', 'tahun': 2021},
//   {'judul': 'Law Of Dart', 'penulis': 'M', 'tahun': 2021},
//   {'judul': 'Clean Arsitecture of Flutter', 'penulis': 'Q', 'tahun': 2021},
//   {'judul': 'Case & Solution Of FLutter & Dart', 'penulis': 'Z', 'tahun': 2021},
//   {'judul': 'Flutter UI', 'penulis': 'B', 'tahun': 2022},
//   {'judul': 'OOP Dasar', 'penulis': 'J', 'tahun': 2022},
//   {'judul': 'User Research', 'penulis': 'R', 'tahun': 2022},
//   {'judul': 'Artimatika & Operator In Dart', 'penulis': 'P', 'tahun': 2022},
//   {'judul': 'Mobile Dev', 'penulis': 'C', 'tahun': 2023},
//   {'judul': 'Implementation of API in Dart', 'penulis': 'N', 'tahun': 2023},
//   {'judul': 'Data Warehousing in Dart', 'penulis': 'X', 'tahun': 2025},
// ];

// // TODO: pisahkan fungsi ke luar main
// //filter
// List<Map<String,dynamic>> filterByTahun(List<Map<String,dynamic>> daftar, int tahun) {
//   List<Map<String, dynamic>> hasil = [];

//   for (var buku in daftar) {
//     if (buku['tahun'] == tahun) {
//       hasil.add(buku);
//     }
//   }

//   return hasil;
// }

// void printBuku(List<Map<String,dynamic>> daftar){
//   for (var buku in daftar) {
//     print('${buku['judul']} - ${buku['tahun']}');
//     print('===================================');
//   }
// }

// void main(){
//   var hasilFilter = filterByTahun(koleksiBuku, 2022);

//   printBuku(hasilFilter);

//   print('Jumlah buku: ${hasilFilter.length}');
// }

//soal4
// import 'package:intl/intl.dart';
// import 'package:intl/date_symbol_data_local.dart';

// mixin Formatter {
//   final formatter = NumberFormat.currency(
//     locale: 'id_ID',
//     symbol: 'Rp ',
//     decimalDigits: 0,
//   );

//   final dateFormatter = DateFormat('dd MMMM yyyy', 'id_ID');
//   final timeFormatter = DateFormat.Hm();
// }

// class Item with Formatter {
//   // TODO: nama, harga, qty
//   String namaProduk;
//   int harga;
//   int qty;

//   Item(this.namaProduk, this.harga, this.qty){
//     if (harga <= 0 || qty <= 0) {
//       throw Exception('Input Dilarang kosong atau mines');
//     }
//   }
//   void showSalling() {
//       print('$namaProduk ($qty pcs): ${formatter.format(harga * qty)}');
//     }
// }

// class Kasir with Formatter {
//   String nameKasir;
//   DateTime timeSelling;
//   List<Item> selling = [];
//   Kasir(this.nameKasir, [DateTime? waktu]) : timeSelling = waktu ?? DateTime.now();
//   // TODO: List<Item>, total(), cetakStruk()

//   void addProduct(Item item){
//     selling.add(item);
//   }

//   int sumallTotal() {
//     return selling.fold(0, (t, m) => t + m.harga * m.qty);
//   }

//   void printStruct(int uangDiberikan) {
//   print('\n🧾 === Struk Belanja ===');
//   print('📅 Tanggal : ${dateFormatter.format(timeSelling)}');
//   print('🕒 Waktu   : ${timeFormatter.format(timeSelling)}');
//   print('👨‍💼 Kasir   : $nameKasir');
//   print('-----------------------------');

//   for (var item in selling) {
//     item.showSalling();
//   }

//   int total = sumallTotal();
//   int kembalian = uangDiberikan - total;

//   print('-----------------------------');
//   print('TOTAL: ${formatter.format(total)}');
//   print('💸 Uang Pembeli : ${formatter.format(uangDiberikan)}');

//   if (uangDiberikan < total) {
//     print('❌ Uang tidak cukup! Kekurangan: ${formatter.format(total - uangDiberikan)}');
//   } else {
//     print('💰 Kembalian    : ${formatter.format(kembalian)}');
//   }

//   print('=============================\n');
// }

// }

// Future<void> main() async {
//   await initializeDateFormatting('id_ID', null); 
//   var kasir = Kasir('Bagas Djunaedi');

//   kasir.addProduct(Item('Karton Goodtime 149g', 12500, 12));
//   kasir.addProduct(Item('Karton Sirup Marjan Pandan', 19800, 12));
//   kasir.addProduct(Item('Beras Platinum Raja 5kg', 72700, 12));
//   kasir.addProduct(Item('Telur Ayam Kampung Isi 24', 37890, 12));

//   int uangPembeli = 2870060;
//   kasir.printStruct(uangPembeli);
// }

// //soal5
// import 'package:intl/intl.dart';

// class Mahasiswa {
//   String _nama = '';
//   double _ipk = 0.0;

//   Mahasiswa(this._nama, double ipk) {
//     this.ipk = ipk;
//   }

//   String get nama => _nama;

//   double get ipk => _ipk;

//   set ipk(double value) {
//     if (value < 0 || value > 4) {
//       print('⚠️ IPK $_nama tidak valid ($value), harus antara 0.0 - 4.0');
//     } else {
//       _ipk = value;
//     }
//   }

//   void info() {
//     final formatter = NumberFormat('0.00');
//     print('Mahasiswa: $_nama | IPK: ${formatter.format(_ipk)}');
//   }
// }

// class MahasiswaAktif extends Mahasiswa {
//   int _semester;

//   MahasiswaAktif(String nama, double ipk, this._semester) : super(nama, ipk);

//   int get semester => _semester;

//   @override
//   void info() {
//     final formatter = NumberFormat('0.00');
//     print('Mahasiswa Aktif: $nama | IPK: ${formatter.format(ipk)} | Semester: $semester');
//   }
// }

// void main() {
//   final formatter = NumberFormat('0.00');

//   List<Mahasiswa> data = [
//     Mahasiswa('Bagas', 3.7),
//     Mahasiswa('Alya', 4.5), // IPK tidak valid
//     MahasiswaAktif('Dimas', 3.2, 5),
//     MahasiswaAktif('Intan', 2.5, 3),
//   ];

//   double totalIpk = 0;
//   int jumlah = 0;

//   print('=== Daftar Mahasiswa ===');
//   for (var mhs in data) {
//     mhs.info();
//     totalIpk += mhs.ipk;
//     jumlah++;
//   }

//   double rataRata = totalIpk / jumlah;
//   print('\n🎓 Rata-rata IPK: ${formatter.format(rataRata)}');
// }
