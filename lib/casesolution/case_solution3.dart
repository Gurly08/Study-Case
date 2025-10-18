// //case 1
// import 'package:intl/intl.dart';
// import 'package:intl/date_symbol_data_local.dart';

// // === Formatter ===
// mixin Formatter {
//   final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
//   final dateFormatter = DateFormat('dd MMMM yyyy', 'id_ID');
//   final timeFormatter = DateFormat.Hm();
// }

// // === Class Barang ===
// class Barang with Formatter {
//   String _nama = '';
//   String _kategori = '';
//   int _stok = 0;
//   int _harga = 0;

//   Barang(String nama, String kategori, int stok, int harga) {
//     this.nama = nama;
//     this.kategori = kategori;
//     this.stok = stok;
//     this.harga = harga;
//   }

//   // Getter
//   String get nama => _nama;
//   String get kategori => _kategori;
//   int get stok => _stok;
//   int get harga => _harga;

//   // Setter dengan validasi
//   set nama(String val) {
//     if (val.isEmpty) throw Exception('Nama tidak boleh kosong');
//     _nama = val;
//   }

//   set kategori(String val) {
//     if (val.isEmpty) throw Exception('Kategori tidak boleh kosong');
//     _kategori = val;
//   }

//   set stok(int val) {
//     if (val < 0) throw Exception('Stok tidak boleh negatif');
//     _stok = val;
//   }

//   set harga(int val) {
//     if (val <= 0) throw Exception('Harga tidak boleh nol');
//     _harga = val;
//   }

//   void tampilkanInfo() {
//     print('🛒 $_nama | $kategori | Stok: $_stok | Harga: ${formatter.format(_harga)}');
//   }
// }

// // === Class Item (untuk transaksi) ===
// class Item {
//   final Barang barang;
//   final int qty;
//   Item(this.barang, this.qty);
// }

// // === Class Kasir ===
// class Kasir with Formatter {
//   String namaKasir;
//   List<Item> transaksi = [];
//   DateTime waktu;

//   Kasir(this.namaKasir, [DateTime? waktu]) : waktu = waktu ?? DateTime.now();

//   void tambahBarang(Item item) {
//     if (item.qty > item.barang.stok) {
//       throw Exception('Stok ${item.barang.nama} tidak cukup');
//     }
//     item.barang.stok -= item.qty;
//     transaksi.add(item);
//   }

//   int total() {
//     return transaksi.fold(0, (sum, item) => sum + item.barang.harga * item.qty);
//   }

//   void cetakStruk(int uangDibayar) {
//     print('\n🧾 Struk Belanja');
//     print('📅 ${dateFormatter.format(waktu)} | ⏰ ${timeFormatter.format(waktu)}');
//     print('👨‍💼 Kasir: $namaKasir\n');

//     for (var item in transaksi) {
//       print('- ${item.barang.nama} (${item.qty}x): ${formatter.format(item.barang.harga * item.qty)}');
//     }

//     int totalBayar = total();
//     print('\n💰 Total: ${formatter.format(totalBayar)}');
//     print('🪙 Uang: ${formatter.format(uangDibayar)}');
//     if (uangDibayar < totalBayar) {
//       print('⚠️ Kekurangan: ${formatter.format(totalBayar - uangDibayar)}');
//     } else {
//       print('✅ Kembalian: ${formatter.format(uangDibayar - totalBayar)}');
//     }
//     print('============================\n');
//   }
// }

// // === Fungsi Filter Barang ===
// void jalankanFilterBarang(
//   List<Barang> data,
//   bool Function(Barang) filter,
//   void Function(Barang) cetak,
// ) {
//   for (var item in data) {
//     if (filter(item)) cetak(item);
//   }
// }

// // === MAIN PROGRAM ===
// Future<void> main() async {
//   await initializeDateFormatting('id_ID', null);

//   List<Barang> gudang = [
//     Barang('Buku Tulis', 'Alat Tulis', 30, 5000),
//     Barang('Pensil', 'Alat Tulis', 50, 2000),
//     Barang('Susu Ultra', 'Minuman', 20, 8000),
//     Barang('Sampo Dove', 'Kebutuhan', 15, 12000),
//   ];

//   Kasir kasir = Kasir('Bagas Djunaedi');

//   print('📦 Daftar Barang Kategori Alat Tulis:');
//   jalankanFilterBarang(
//     gudang,
//     (b) => b.kategori == 'Alat Tulis',
//     (b) => b.tampilkanInfo(),
//   );

//   // === Transaksi
//   try {
//     kasir.tambahBarang(Item(gudang[0], 5)); // Buku Tulis
//     kasir.tambahBarang(Item(gudang[1], 10)); // Pensil
//     // Contoh error: melebihi stok
//     kasir.tambahBarang(Item(gudang[2], 25)); // Susu Ultra stok hanya 20
//   } catch (e) {
//     print('❌ Gagal Menambahkan Barang: $e');
//   }

//   kasir.cetakStruk(50000);

//   print('\n📦 Stok Gudang Setelah Transaksi:');
//   for (var item in gudang) {
//     item.tampilkanInfo();
//   }
// }

//case 2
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
//       throw Exception('❌ IPK $_nama tidak valid ($value)');
//     }
//     _ipk = value;
//   }

//   void info() => print('🎓 $nama | IPK: ${ipk.toStringAsFixed(2)}');
// }

// class MahasiswaAktif extends Mahasiswa {
//   int _semester = 1;
//   bool isHadir;

//   MahasiswaAktif(String nama, double ipk, this._semester, this.isHadir)
//       : super(nama, ipk);

//   int get semester => _semester;

//   @override
//   void info() {
//     print('🧑‍🎓 $nama | IPK: ${ipk.toStringAsFixed(2)} | Semester: $semester | '
//           'Status: ${isHadir ? '✅ Hadir' : '❌ Tidak Hadir'}');
//   }
// }

// void main() {
//   List<MahasiswaAktif> data = [
//     MahasiswaAktif('Bagas', 3.74, 5, true),
//     MahasiswaAktif('Alya', 2.5, 4, false),
//     MahasiswaAktif('Sandy', 3.1, 6, true),
//     MahasiswaAktif('Joko', 1.8, 3, false),
//     MahasiswaAktif('Raisa', 3.9, 2, true),
//   ];

//   print('📋 Daftar Absensi Mahasiswa Aktif');
//   data.forEach((mhs) => mhs.info());

//   var hadir = data.where((mhs) => mhs.isHadir).toList();
//   var totalHadir = hadir.length;
//   var totalMhs = data.length;

//   print('\n✅ Jumlah Hadir: $totalHadir dari $totalMhs mahasiswa');
//   print('📍 Persentase Kehadiran: ${(totalHadir / totalMhs * 100).toStringAsFixed(1)}%');

//   print('\n📊 Mahasiswa dengan IPK ≥ 3.5 dan Hadir:');
//   var unggulan = data
//       .where((m) => m.ipk >= 3.5 && m.isHadir)
//       .map((m) => '- ${m.nama} (IPK: ${m.ipk})')
//       .toList();
//   unggulan.forEach((nama) => print(nama));
// }

//case3
// class Penyimpanan<T> {
//   String label;
//   T data;

//   Penyimpanan(this.label, this.data);

//   void printInfo() {
//     print('🔸 Label: $label');
//     print('🔹 Data: $data');
//     print('🧬 Tipe: ${data.runtimeType}');

//     // Jika data adalah List
//     if (data is List) {
//       print('🔽 Isi List:');
//       for (var item in data) {
//         print('  - $item');
//       }
//     }

//     print('-------------------------');
//   }
// }

// void main() {
//   List<Penyimpanan> daftar = [
//     Penyimpanan<String>('Nama', 'Bagas Djunaedi'),
//     Penyimpanan<int>('Usia', 24),
//     Penyimpanan<bool>('Sudah Lulus', true),
//     Penyimpanan<List<String>>('Hobi', ['Ngoding', 'Makan', 'Tidur']),
//     Penyimpanan<double>('IPK', 3.74),
//   ];

//   for (var item in daftar) {
//     item.printInfo();
//   }
// }

//case4
// import 'package:intl/intl.dart';

// class Mahasiswa {
//   String nama;
//   String nim;
//   String jurusan;
//   double ipk;

//   Mahasiswa(this.nama, this.nim, this.jurusan, this.ipk);

//   void cetak() {
//     final ipkFormat = NumberFormat('0.00');
//     print('👤 $nama | NIM: $nim | Jurusan: $jurusan | IPK: ${ipkFormat.format(ipk)}');
//   }
// }

// // Fungsi pemrosesan string mentah
// Mahasiswa? prosesString(String input) {
//   var parts = input.split(',').map((e) => e.trim()).toList();

//   if (parts.length != 4) {
//     print('⚠️ Format data tidak lengkap: $input');
//     return null;
//   }

//   String nama = parts[0];
//   String nim = parts[1];
//   String jurusan = parts[2];
//   double? ipk = double.tryParse(parts[3]);

//   if (ipk == null || ipk < 0 || ipk > 4) {
//     print('⚠️ IPK tidak valid untuk $nama: ${parts[3]}');
//     return null;
//   }

//   return Mahasiswa(nama, nim, jurusan, ipk);
// }

// void main() {
//   List<String> dataInput = [
//     ' Bagas Djunaedi , 20200801166 , Ilmu Komputer , 3.73 ',
//     ' Sarah Mahardika , 20200801199 , Sistem Informasi , 4.1 ',
//     ' Andi Nugroho , 20200801155 , Teknik Informatika , 3.2 ',
//     '   , 20200801123 , Teknik Komputer , 3.5 ',
//   ];

//   List<Mahasiswa> daftarValid = [];

//   for (var baris in dataInput) {
//     var hasil = prosesString(baris);
//     if (hasil != null) {
//       daftarValid.add(hasil);
//     }
//   }

//   print('\n📋 Data Mahasiswa Valid:');
//   for (var mhs in daftarValid) {
//     mhs.cetak();
//   }
// }


//case4
// import 'package:intl/intl.dart';

// final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

// class Produk {
//   String nama;
//   int harga;
//   int stok;

//   Produk(this.nama, this.harga, this.stok);

//   void info() {
//     print('$nama - ${formatter.format(harga)} ($stok pcs)');
//   }
// }

// void main() {
//   List<Produk> daftarProduk = [
//     Produk('Roti Bakar', 15000, 10),
//     Produk('Air Mineral', 5000, 30),
//     Produk('Kopi Susu', 18000, 15),
//     Produk('Es Teh', 7000, 20),
//     Produk('Nasi Goreng', 20000, 12),
//   ];

//   print('📦 Semua Produk:');
//   daftarProduk.forEach((p) => p.info());

//   print('\n🔍 Produk di atas Rp10.000:');
//   var hasilFilter = daftarProduk.where((p) => p.harga > 10000).toList();
//   hasilFilter.forEach((p) => p.info());

//   print('\n⬇️ Urutan Harga Termahal ke Termurah:');
//   daftarProduk.sort((a, b) => b.harga.compareTo(a.harga));
//   daftarProduk.forEach((p) => p.info());
// }

//case5
// import 'package:intl/intl.dart';

// final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

// class Produk {
//   String nama;
//   int harga;

//   Produk(this.nama, this.harga);

//   void info() {
//     print('$nama - ${formatter.format(harga)}');
//   }
// }

// // ✅ Fungsi higher-order
// void prosesDiskon(List<Produk> listProduk, int Function(int) callbackDiskon) {
//   for (var item in listProduk) {
//     int hargaDiskon = callbackDiskon(item.harga);
//     print('${item.nama} => Harga Awal: ${formatter.format(item.harga)}, '
//         'Harga Diskon: ${formatter.format(hargaDiskon)}');
//   }
// }

// void main() {
//   List<Produk> daftar = [
//     Produk('Laptop', 7500000),
//     Produk('Smartphone', 4200000),
//     Produk('Tablet', 3800000),
//   ];

//   print('📢 Promo Diskon 10%!');
//   prosesDiskon(daftar, (harga) => (harga * 0.9).toInt());

//   print('\n📢 Promo Diskon 20% untuk barang > Rp5.000.000');
//   prosesDiskon(daftar, (harga) {
//     if (harga > 5000000) {
//       return (harga * 0.8).toInt();
//     }
//     return harga;
//   });
// }

//case6
//jenis pembuatan code dalam bentuk eksternal logic dimana fungsi dan class berada di luar atau memiliki tempat masing masing, dan akan tetap bisa dipanggil dengan cara polymorphism
// import 'package:intl/intl.dart';

// // 🎯 Formatter
// mixin Formatter {
//   final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
// }

// // 🧑‍💼 Tamu Reguler
// class Tamu with Formatter {
//   String nama;
//   int hariMenginap;
//   int hargaPerMalam;

//   Tamu(this.nama, this.hariMenginap, this.hargaPerMalam);
// }

// // 👑 Tamu VIP (dengan diskon)
// class TamuVIP extends Tamu {
//   int diskonPersen;

//   TamuVIP(String nama, int hariMenginap, int hargaPerMalam, this.diskonPersen)
//       : super(nama, hariMenginap, hargaPerMalam);
// }

// // ✅ Fungsi luar — menghitung total bayar (polymorphic via tipe objek)
// double hitungTotal(Tamu t) {
//   double subtotal = t.hariMenginap * t.hargaPerMalam.toDouble();

//   // Cek apakah tamu adalah VIP
//   if (t is TamuVIP) {
//     double potongan = subtotal * (t.diskonPersen / 100);
//     return subtotal - potongan;
//   }

//   return subtotal;
// }

// // ✅ Fungsi tampil info (pakai juga fungsi luar)
// void tampilkanInfo(Tamu t) {
//   final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
//   print(t is TamuVIP ? "👑 Tamu VIP: ${t.nama}" : "🧑‍💼 Tamu Reguler: ${t.nama}");
//   print("📅 Hari Menginap : ${t.hariMenginap} malam");
//   print("💸 Harga/Malam   : ${formatter.format(t.hargaPerMalam)}");

//   if (t is TamuVIP) {
//     print("🎁 Diskon Khusus : ${t.diskonPersen}%");
//   }

//   print("🧾 Total Bayar   : ${formatter.format(hitungTotal(t))}");
//   print("────────────────────────────────────");
// }

// void main() {
//   List<Tamu> daftarTamu = [
//     Tamu("Andi", 3, 250000),
//     TamuVIP("Bagas", 5, 300000, 20),
//     Tamu("Rina", 2, 200000),
//     TamuVIP("Sari", 4, 400000, 10),
//   ];

//   print("\n✨🏨 RINGKASAN BOOKING HOTEL 🏨✨\n");

//   for (var t in daftarTamu) {
//     tampilkanInfo(t); // Semua logika tampil + hitung di luar
//   }

//   print("Terima kasih telah menggunakan layanan kami 🙏🌟\n");
// }


//case7 Sistem Reservasi Hotel
import 'package:intl/intl.dart';

// 🎯 Formatter
mixin Formatter {
  final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
  String formatJam(DateTime time) => DateFormat.Hm().format(time);
}
//=================================================================
// 🛌 Abstract Class Kamar
// //💡 Penjelasan:
// Bagian Kode	Penjelasan
// abstract class	Artinya class ini tidak bisa langsung dibuat objek. Wajib dibuat turunannya seperti KamarReguler, KamarVIP.
// final int hargaPerMalam;	Properti wajib semua kamar. Ditentukan di konstruktor turunannya. final artinya tidak bisa diubah setelah dibuat.
// String get jenis;	Ini getter abstrak. Artinya, semua anak class harus meng-override properti ini. Kita tidak simpan di constructor karena sifatnya konstan.
// int hitungHarga(...)	Fungsi abstrak, wajib di-override. Parameternya hariMenginap, karena harga tergantung jumlah hari.
// with Formatter	Ini mixin. Biar semua class kamar punya akses ke NumberFormat tanpa ulangi kode.

// ❓ Kenapa int hitungHarga(int hariMenginap) ada parameter?
// Karena:

// Fungsi ini digunakan saat ingin menghitung harga untuk berapa hari tamu menginap

// Class Kamar tidak tahu berapa lama tamu menginap (itu ada di class Tamu)

// Makanya parameter ini dikirim dari luar (saat digunakan di Reservasi).//
abstract class Kamar with Formatter {
  final int hargaPerMalam;
  String get jenis;

  Kamar(this.hargaPerMalam);

  int hitungHarga(int hariMenginap);
}

//=================================================================
//💡 Penjelasan:
// Bagian	Penjelasan
// extends Kamar	Artinya class ini adalah turunan (child) dari Kamar. Wajib implementasi semua method dan getter abstrak.
// super(300000)	Kita memanggil konstruktor parent (Kamar) dan mengisi hargaPerMalam = 300000
// @override	Ini adalah keyword wajib kalau kamu mengganti atau melengkapi method dari parent
// String get jenis => 'Reguler';	Ini adalah getter sederhana. Kamu cukup buat get bukan properti, jadi kamu tidak perlu this.jenis.
// int hitungHarga(...) => ...	Ini adalah implementasi method hitungHarga, sesuai rumus: harga x hari
class KamarReguler extends Kamar {
  KamarReguler() : super(300000);

  @override
  String get jenis => 'Reguler';

  @override
  int hitungHarga(int hariMenginap) => hargaPerMalam * hariMenginap;
}

//=================================================================
//
class KamarVIP extends Kamar {
  KamarVIP() : super(500000);

  @override
  String get jenis => 'VIP';

  @override
  int hitungHarga(int hariMenginap) {
    int total = hargaPerMalam * hariMenginap;
    if (hariMenginap >= 3) {
      total -= 200000; // diskon tetap
    }
    return total;
  }
}

//=================================================================
// 👤 Tamu
class Tamu {
  String _nama;
  int _hariMenginap;

  Tamu(this._nama, this._hariMenginap) {
    if (_hariMenginap <= 0) throw ArgumentError('Hari menginap harus lebih dari 0');
  }

  String get nama => _nama;
  int get hariMenginap => _hariMenginap;
}

//=================================================================
// 🎁 Diskon Policy
class DiskonPolicy {
  final int minimalHari;
  final double persenDiskon;

  DiskonPolicy({this.minimalHari = 5, this.persenDiskon = 0.1});

  bool berhakDiskon(int hariMenginap) => hariMenginap >= minimalHari;

  int hitungDiskon(int totalHarga, int hariMenginap) {
    if (berhakDiskon(hariMenginap)) {
      return (totalHarga * persenDiskon).round();
    }
    return 0;
  }
}

//=================================================================
// 🕰️ Sanksi Telat Checkout
class SanksiPolicy {
  final DateTime batasCheckout = DateTime(2025, 1, 1, 12, 0); // jam 12.00
  final int denda = 100000;

  bool kenaDenda(DateTime jamCheckout) => jamCheckout.isAfter(batasCheckout);
}

//=================================================================
// 🧾 Reservasi
class Reservasi with Formatter {
  final Tamu tamu;
  final Kamar kamar;
  final DateTime jamCheckout;

  final DiskonPolicy _diskonPolicy = DiskonPolicy();
  final SanksiPolicy _sanksiPolicy = SanksiPolicy();

  String catatan = '';

  Reservasi(this.tamu, this.kamar, this.jamCheckout);

  int get hargaKamar => kamar.hitungHarga(tamu.hariMenginap);
  int get potonganDiskon => _diskonPolicy.hitungDiskon(hargaKamar, tamu.hariMenginap);
  int get sanksi => _sanksiPolicy.kenaDenda(jamCheckout) ? _sanksiPolicy.denda : 0;

  int get totalBayar => hargaKamar - potonganDiskon + sanksi;

  void cetakStruk() {
    // Buat catatan
    List<String> notes = [];
    if (potonganDiskon > 0) notes.add('Diskon 10%');
    if (sanksi > 0) notes.add('Denda telat checkout');
    catatan = notes.join(', ') == '' ? '-' : notes.join(', ');

    print('''
📄 STRUK RESERVASI
====================================
Nama Tamu      : ${tamu.nama}
Tipe Kamar     : ${kamar.jenis}
Durasi Inap    : ${tamu.hariMenginap} malam
Jam Checkout   : ${formatJam(jamCheckout)}

Harga Kamar    : ${formatter.format(hargaKamar)}
Diskon         : - ${formatter.format(potonganDiskon)}
Denda Telat    : + ${formatter.format(sanksi)}

TOTAL BAYAR    : ${formatter.format(totalBayar)}
Catatan        : $catatan
====================================
''');
  }
}

//=================================================================
// 🏨 Hotel
class Hotel {
  final List<Reservasi> _list = [];

  void tambah(Reservasi rsv) => _list.add(rsv);

  void tampilkan() {
    if (_list.isEmpty) {
      print('Belum ada reservasi.');
      return;
    }
    for (var r in _list) {
      r.cetakStruk();
    }
  }
}

//=================================================================
// 🚀 MAIN
void main() {
  Hotel hotel = Hotel();

  // Tamu 1: Tidak dapat diskon, tidak telat
  hotel.tambah(
    Reservasi(
      Tamu('Bagas Djunaedi', 2),
      KamarReguler(),
      DateTime(2025, 1, 1, 11, 45),
    ),
  );

  // Tamu 2: Dapat diskon, telat checkout
  hotel.tambah(
    Reservasi(
      Tamu('Melvyn Kearney', 6),
      KamarVIP(),
      DateTime(2025, 1, 1, 14, 30),
    ),
  );

  // Tampilkan semua
  hotel.tampilkan();
}

