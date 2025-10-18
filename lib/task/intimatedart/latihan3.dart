// //soal1
// // TODO: Buat class Pegawai dengan getter-setter validasi skor
// //   class Pegawai with Formatter{
// //     String _nama = '';
// //     String _divisi = '';
// //     double _skor = 0;

// //     Pegawai(this._nama,this._divisi);

// //     String get nama => _nama;
// //     String get divisi => _divisi;
// //     double get skor => _skor;

// //     set skor(double val){
// //       if (val < 0.0 || val > 5.0) {
// //         throw Exception('Hanya menerima skor diatas 0.0-5.0');
// //       }else{
// //         _skor =val;
// //       }
// //     }
// //   }
// // // // TODO: Gunakan mixin Formatter untuk format angka dan status
// // mixin Formatter{
// //   String validasiStatus(double skor){
// //     if (skor >= 4.0) {
// //       return 'Exelent';
// //     } else if(skor >= 2.5){
// //       return 'Good Job';
// //     }else{
// //       return 'Nice';
// //     }
// //   }
// // }
// // // // TODO: Fungsi cetakLaporan(List<Pegawai>)
// // void cetakLaporan(List<Pegawai> daftarPegawai){
// //   for (var pegawai in daftarPegawai) {
// //     pegawai.nama;
// //     pegawai.divisi;
// //     pegawai.skor;
// //     pegawai.validasiStatus(pegawai.skor);

// //     print('--Penilaian Pegawai--');
// //     print('Nama: ${pegawai.nama} | Divisi: ${pegawai.divisi} | Skor: ${pegawai.skor.toStringAsFixed(2)} | Status: ${pegawai.validasiStatus(pegawai.skor)}');

// //   }
// // }
// // void main() {
// //   // TODO: Buat beberapa Pegawai
// //   var pg1 = Pegawai('Bagas Djunaedi', 'IT Command Center');
// //   var pg2 = Pegawai('Ida', 'Finance');
// //   var pg3 = Pegawai('Rendi', 'IT DBO');

// //   pg1.skor = 5.00;
// //   pg2.skor = 3.68;
// //   pg3.skor = 2.43;

// //   List<Pegawai> daftarPegawai = [pg1,pg2,pg3];
// //   // TODO: Panggil cetakLaporan()
// //   cetakLaporan(daftarPegawai);

// // }

// //soal 2
// // import 'package:intl/intl.dart';

// // mixin Formatter {
// //   final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
// // }//

// // class Barang with Formatter {
// //   String _barang;
// //   String _kategori;
// //   int _stok;
// //   int _harga;

// //   //penampilan list harus sesuai urutan constractor ininya
// //   Barang(this._barang, this._kategori, this._harga, this._stok);

// //   // Getter
// //   String get barang => _barang;
// //   String get kategori => _kategori;
// //   int get stok => _stok;
// //   int get harga => _harga;

// //   // Setter + Validasi
// //   set barang(String val) {
// //     if (val.isEmpty) throw Exception('Nama Barang Tidak Boleh Kosong!!');
// //     _barang = val;
// //   }

// //   set kategori(String val) {
// //     if (val.isEmpty) throw Exception('Kategori Tidak Boleh Kosong!!');
// //     _kategori = val;
// //   }

// //   set stok(int val) {
// //     if (val < 0) throw Exception('Inputan Stok Tidak Boleh Kurang dari 0!!');
// //     _stok = val;
// //   }

// //   set harga(int val) {
// //     if (val <= 0) throw Exception('Inputan Harga Tidak Boleh Kurang dari atau sama dengan 0!!');
// //     _harga = val;
// //   }
// // }

// // // nampilin  info barang
// // void tampilkanBarang(Barang b){
// //   print('Nama Barang  : ${b.barang}');
// //   print('Kategori     : ${b.kategori}');
// //   print('Stok Barang  : ${b.stok}');
// //   print('Harga Barang : ${b.formatter.format(b.harga)}'); // ← Fix di sini
// //   print('-----------------------------');
// // }

// // // Filter buat stok barang
// // List<Barang> filterHabis(List<Barang> daftar){
// //   return daftar.where((b) => b.stok < 10).toList();
// // }

// // // Fungsi utama
// // void main(){
// //   List<Barang> daftarBarang = [
// //   Barang('Kopi Bubuk', 'Minuman', 25000, 25),
// //   Barang('Gula', 'Dapur', 12000, 8),
// //   Barang('Teh Celup', 'Minuman', 18000, 5),
// //   Barang('Minyak Goreng', 'Dapur', 40000, 30),
// //   Barang('Tisu Gulung', 'Kebersihan', 15000, 7),
// //   Barang('Sabun Cuci', 'Kebersihan', 10000, 3),
// // ];


// //   print('=== Barang Hampir Habis (Stok < 10) ===\n');
// //   final hampirHabis = filterHabis(daftarBarang);
// //   for (var barang in hampirHabis) {
// //     tampilkanBarang(barang);
// //   }
// // }


// //soal3
// // Gunakan mixin Formatter
// // import 'package:intl/intl.dart';
// // mixin Formatter{
// //   final formatter = NumberFormat.currency(
// //     locale: 'id_ID',
// //     symbol: 'Rp ',
// //     decimalDigits: 0,
// //   );
// // }
// // // class Tiket { // TODO: _film, _harga }
// // class Tiket with Formatter{
// //   String _film;
// //   int _harga;

// //   Tiket(this._film,this._harga);

// //   //get + set validasi
// //   String get film => _film;
// //   set film(String val){
// //     if(val.isEmpty) throw Exception('Judul Film Tidak Boleh Kosong');
// //     _film = val;
// //   }

// //   int get harga => _harga;
// //   set harga(int val){
// //     if(val <= 0) throw Exception('Input Harga Tidak Boleh Kosong');
// //     _harga = val;
// //   }

// //   int get totalBayar => _harga;

// //   void cetak(){
// //     print('🎟️ Tiket Reguler');
// //     print('Judul Film : $_film');
// //     print('Harga /sit : ${formatter.format(_harga)}');
// //     print('Total Bayar: ${formatter.format(totalBayar)}');
// //   }

// // }
// // // class TiketVIP extends Tiket { // TODO: _biayaFasilitas }
// // class TiketVIP extends Tiket{
// //   int _biayaFasilitas;

// //   TiketVIP(String film, int harga, this._biayaFasilitas) :super(film,harga);

// //   int get biayaFasilitas => _biayaFasilitas;
// //   set biayaFasilitas(int val){
// //     if(val < 0) throw Exception('Biaya Fasilitas Tidak Boleh Negatif');
// //   }

// //   @override
// //   int get totalBayar => harga + biayaFasilitas;

// //   @override
// //   void cetak() {
// //     print('🎟️ Tiket VIP');
// //     print('Judul Film     : $film');
// //     print('Harga /Sit     : ${formatter.format(harga)}');
// //     print('Biaya Fasilitas: ${formatter.format(_biayaFasilitas)}');
// //     print('Total Bayar    : ${formatter.format(totalBayar)}');
// //     print('---------------------------');
// //   }
  
// // }
// // // Hitung total bayar & cetak tiket

// // void main() {
// //   // TODO: buat list tiket campuran Reguler & VIP
// //   List<Tiket> daftarTiket = [
// //     Tiket('Inside Out 2', 50000),
// //     TiketVIP('Deadpool 3', 70000, 30000),
// //     Tiket('Kingdom of the Planet of the Apes', 55000),
// //     TiketVIP('Avengers: Secret Wars', 90000, 50000),
// //   ];
// //   // TODO: tampilkan detail semua tiket
// //   for (var tiket in daftarTiket) {
// //     tiket.cetak();
// //   }
// // }

// //soal4
// // import 'package:intl/intl.dart';
// // import 'package:intl/date_symbol_data_local.dart';

// // // === ENUM Kategori Barang ===
// // enum Kategori { alatTulis, minuman, kebutuhan }

// // extension KategoriExtension on Kategori {
// //   String get label {
// //     switch (this) {
// //       case Kategori.alatTulis:
// //         return 'Alat Tulis';
// //       case Kategori.minuman:
// //         return 'Minuman';
// //       case Kategori.kebutuhan:
// //         return 'Kebutuhan';
// //     }
// //   }
// // }

// // // === MIXIN Formatter ===
// // mixin Formatter {
// //   final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
// //   final dateFormatter = DateFormat('dd MMMM yyyy', 'id_ID');
// //   final timeFormatter = DateFormat.Hm();
// // }

// // // === CLASS Barang ===
// // class Barang with Formatter {
// //   String _nama = '';
// //   Kategori _kategori;
// //   int _stok = 0;
// //   int _harga = 0;

// //   Barang(String nama, Kategori kategori, int stok, int harga)
// //       : _kategori = kategori {
// //     this.nama = nama;
// //     this.stok = stok;
// //     this.harga = harga;
// //   }

// //   // Getter
// //   String get nama => _nama;
// //   Kategori get kategori => _kategori;
// //   int get stok => _stok;
// //   int get harga => _harga;

// //   // Setter
// //   set nama(String val) {
// //     if (val.isEmpty) throw Exception('Nama tidak boleh kosong');
// //     _nama = val;
// //   }

// //   set stok(int val) {
// //     if (val < 0) throw Exception('Stok tidak boleh negatif');
// //     _stok = val;
// //   }

// //   set harga(int val) {
// //     if (val <= 0) throw Exception('Harga tidak boleh nol');
// //     _harga = val;
// //   }

// //   void tampilkanInfo() {
// //     print('🛒 $_nama | ${_kategori.label} | Stok: $_stok | Harga: ${formatter.format(_harga)}');
// //   }
// // }

// // // === CLASS Item (Transaksi) ===
// // class Item {
// //   final Barang barang;
// //   final int qty;
// //   Item(this.barang, this.qty);
// // }

// // // === CLASS Kasir ===
// // class Kasir with Formatter {
// //   String namaKasir;
// //   List<Item> _sementara = [];
// //   DateTime waktu;

// //   Kasir(this.namaKasir, [DateTime? waktu]) : waktu = waktu ?? DateTime.now();

// //   void tambahBarang(Item item) {
// //     if (item.qty > item.barang.stok) {
// //       throw Exception('Stok ${item.barang.nama} tidak cukup');
// //     }
// //     _sementara.add(item);
// //   }

// //   int total() {
// //     return _sementara.fold(0, (sum, item) => sum + item.barang.harga * item.qty);
// //   }

// //   void prosesTransaksi(int uangDibayar) {
// //     int totalBayar = total();

// //     if (uangDibayar < totalBayar) {
// //       print('\n❌ Uang dibayar tidak cukup. Transaksi dibatalkan.');
// //       print('💰 Total: ${formatter.format(totalBayar)}');
// //       print('🪙 Uang Dibayar: ${formatter.format(uangDibayar)}');
// //       print('⚠️ Kekurangan: ${formatter.format(totalBayar - uangDibayar)}\n');
// //       return;
// //     }

// //     // Lanjut proses transaksi dan update stok
// //     for (var item in _sementara) {
// //       item.barang.stok -= item.qty;
// //     }

// //     // Cetak struk
// //     print('\n🧾 Struk Belanja');
// //     print('📅 ${dateFormatter.format(waktu)} | ⏰ ${timeFormatter.format(waktu)}');
// //     print('👨‍💼 Kasir: $namaKasir\n');

// //     for (var item in _sementara) {
// //       print('- ${item.barang.nama} (${item.qty}x): ${formatter.format(item.barang.harga * item.qty)}');
// //     }

// //     print('\n💰 Total: ${formatter.format(totalBayar)}');
// //     print('🪙 Uang: ${formatter.format(uangDibayar)}');
// //     print('✅ Kembalian: ${formatter.format(uangDibayar - totalBayar)}');
// //     print('============================\n');
// //   }
// // }

// // // === Fungsi Filter Barang ===
// // void jalankanFilterBarang(
// //   List<Barang> data,
// //   bool Function(Barang) filter,
// //   void Function(Barang) cetak,
// // ) {
// //   for (var item in data) {
// //     if (filter(item)) cetak(item);
// //   }
// // }

// // // === MAIN ===
// // Future<void> main() async {
// //   await initializeDateFormatting('id_ID', null);

// //   // Daftar Gudang
// //   List<Barang> gudang = [
// //     Barang('Buku Tulis', Kategori.alatTulis, 30, 5000),
// //     Barang('Pensil', Kategori.alatTulis, 50, 2000),
// //     Barang('Susu Ultra', Kategori.minuman, 20, 8000),
// //     Barang('Sampo Dove', Kategori.kebutuhan, 15, 12000),
// //   ];

// //   // Buat Kasir
// //   Kasir kasir = Kasir('Bagas Djunaedi');

// //   // Tampilkan barang kategori Alat Tulis
// //   print('📦 Daftar Barang Kategori Alat Tulis:');
// //   jalankanFilterBarang(
// //     gudang,
// //     (b) => b.kategori == Kategori.alatTulis,
// //     (b) => b.tampilkanInfo(),
// //   );

// //   // === Transaksi
// //   try {
// //     kasir.tambahBarang(Item(gudang[0], 5)); // Buku Tulis
// //     kasir.tambahBarang(Item(gudang[1], 10)); // Pensil
// //     kasir.tambahBarang(Item(gudang[2], 2)); // Susu Ultra
// //   } catch (e) {
// //     print('❌ Gagal Menambahkan Barang: $e');
// //   }

// //   // Lanjut ke pembayaran
// //   kasir.prosesTransaksi(178090); // ganti nilai ini untuk coba gagal bayar

// //   // Tampilkan stok akhir
// //   print('\n📦 Stok Gudang Setelah Transaksi:');
// //   for (var item in gudang) {
// //     item.tampilkanInfo();
// //   }
// // }

// //soal 5
// // File: absensi_mahasiswa.dart
// class Mahasiswa {
//   String _nama = '';
//   double _kehadiran = 0.0;

//   Mahasiswa(this._nama, this._kehadiran) {
//     if (_kehadiran < 0 || _kehadiran > 100) {
//       throw Exception('Kehadiran harus di antara 0–100');
//     }
//   }

//   String get nama => _nama;
//   double get kehadiran => _kehadiran;

//   set nama(String value) => _nama = value;

//   set kehadiran(double value) {
//     if (value < 0 || value > 100) {
//       throw Exception('Kehadiran harus antara 0–100');
//     }
//     _kehadiran = value;
//   }

//   void lapor() {
//     print('Mahasiswa: $_nama');
//     print('Kehadiran: $_kehadiran%');
//   }
// }

// class MahasiswaAktif extends Mahasiswa {
//   int _semester;

//   MahasiswaAktif(String nama, double kehadiran, this._semester)
//       : super(nama, kehadiran);

//   int get semester => _semester;
//   set semester(int value) => _semester = value;

//   @override
//   void lapor() {
//     print('Mahasiswa Aktif: $nama (Semester $semester)');
//     print('Kehadiran: $kehadiran%');
//     if (kehadiran < 80.0) {
//       print('Status: ❌ Belum Memenuhi Syarat Kehadiran');
//     } else {
//       print('Status: ✅ Memenuhi Syarat Kehadiran');
//     }
//   }
// }

// void tampilkanAbsensi(List<Mahasiswa> daftar) {
//   print('\n=== Laporan Absensi Mahasiswa ===');
//   for (var mhs in daftar) {
//     mhs.lapor();
//     print('---------------------');
//   }
// }

// void main() {
//   // Daftar Mahasiswa Campuran
//   List<Mahasiswa> daftarMahasiswa = [
//     Mahasiswa('Aldo', 90),
//     Mahasiswa('Bunga', 70),
//     MahasiswaAktif('Citra', 85, 3),
//     MahasiswaAktif('Doni', 60, 5),
//     MahasiswaAktif('Eka', 100, 1),
//   ];

//   tampilkanAbsensi(daftarMahasiswa);
// }


