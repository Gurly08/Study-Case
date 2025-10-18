// //soal1
// import 'package:intl/intl.dart';

// mixin Formatter{
//   final formatter = NumberFormat.currency(
//     locale: 'id_ID',
//     symbol: 'Rp ',
//     decimalDigits: 0,
//   );
// }

// class KaryawanKontrak with Formatter{
//   String _nama;
//   int _durasi;
//   double _gajiBulanan;

//   KaryawanKontrak(this._nama,this._durasi,this._gajiBulanan);

//   String get nama => _nama;
//   int get durasi => _durasi;
//   set durasi(int val){
//     if(val <= 0) throw Exception('Durasi harus lebih dari nol');
//     _durasi = val;
//   }

//   double get gajiBulanan => _gajiBulanan;
//   set gajiBulanan(double val){
//     if(val <= 1000000) throw Exception('Input Gaji Harus lebih 1 juta');
//     _gajiBulanan = val;
//   }
// }

// double hitungTotalGaji(KaryawanKontrak k){
//   return k.durasi * k.gajiBulanan;
// }

// void main(){
//   try {
//     var kar1 = KaryawanKontrak(
//       'Bagas Djunaedi',
//       3,
//       5500000);
//       print('Nama       : ${kar1.nama}');
//       print('Durasi     : ${kar1.durasi} Bulan');
//       print('Total Gaji : ${kar1.formatter.format(hitungTotalGaji(kar1))}');
//   } catch (e) {
//     print('Error: $e');
//   } finally {
//     print('⏹  Selesai perhitungan');
//     print('=======================');
//   }
// }

//soal2
// import 'package:intl/intl.dart';

// mixin Formatter {
//   final formatter = NumberFormat.currency(
//     locale: 'id_ID',
//     symbol: 'Rp ',
//     decimalDigits: 0,
//   );
// }

// class Guest with Formatter {
//   String _nama;
//   int _hariMenginap;
//   int _hargaPerMalam;

//   Guest(this._nama, this._hariMenginap, this._hargaPerMalam);

//   String get nama => _nama;
//   set nama(String val) {
//     if (val.isEmpty) throw Exception('input name should not be empty');
//     _nama = val;
//   }

//   int get hari => _hariMenginap;
//   set hari(int val) {
//     if (val <= 0) throw Exception('input day should not be empty');
//     _hariMenginap = val;
//   }

//   int get harga => _hargaPerMalam;
//   set harga(int val) {
//   if (val <= 0) throw Exception('input price should not be empty');
//   _hargaPerMalam = val; // <== tambahkan ini
// }


//   double sumTotal() {
//     return _hariMenginap * _hargaPerMalam.toDouble();
//   }

//   void tampilkanInfo() {
//     print("🧑 Guest Reguler  : $_nama");
//     print("📅 Hari Menginap : $_hariMenginap malam");
//     print("💸 Harga/Malam   : ${formatter.format(_hargaPerMalam)}");
//     print("🧾 Total Bayar   : ${formatter.format(sumTotal())}");
//     print("────────────────────────────────────");
//   }
// }

// class GuestVIP extends Guest {
//   int _diskonPersen;

//   GuestVIP(String nama, int hari, int harga, this._diskonPersen)
//     : super(nama, hari, harga);

//   @override
//   double sumTotal() {
//     double subtotal = super.sumTotal();
//     double piece = subtotal * (_diskonPersen / 100);
//     return subtotal - piece;
//   }

//   @override
//   void tampilkanInfo() {
//     print("👑 Guest VIP      : $nama");
//     print("📅 Hari Menginap : $hari malam");
//     print("💸 Harga/Malam   : ${formatter.format(harga)}");
//     print("🎁 Diskon Khusus : $_diskonPersen%");
//     print("🧾 Total Bayar   : ${formatter.format(sumTotal())}");
//     print("💖 Terima kasih telah booking VIP!");
//     print("────────────────────────────────────");
//   }
// }

// void main(){
//   List<Guest> daftarGuest = [
//     Guest("Andi", 3, 250000),
//     GuestVIP("Bagas", 5, 300000, 20),
//     Guest("Rina", 2, 200000),
//     GuestVIP("Choloe", 4, 400000, 10),
//   ];

//   print("\n✨🏨 RINGKASAN BOOKING HOTEL 🏨✨\n");

//   for (var guest in daftarGuest) {
//     guest.tampilkanInfo();
//   }

//   print("Thank you for trusting your holiday at Hotel Garden Fairy 🙏🌟");
// }

// //soal3
// import 'package:intl/intl.dart';

// mixin Formatter{
//   final formatter = NumberFormat.currency(
//     locale: 'id_ID',
//     symbol: 'Rp ',
//     decimalDigits: 0
//   );
// }

// class ProdukTerjual with Formatter{
//   String _name;
//   int _jumlah;
//   int _hargaSatuan;

//   ProdukTerjual(this._name,this._hargaSatuan,this._jumlah);

//   String get name => _name;
//   set nama(String val){
//     if(val.isEmpty) throw Exception('cant be emphty');
//     _name = val;
//   }
//   int get harga => _hargaSatuan;
//   set harga(int val){
//     if(val <= 0) throw Exception('cant be emphty');
//     _hargaSatuan = val;
//   }
//   int get jumlah => _jumlah;
//   set jumlah(int val){
//     if(val <= 0) throw Exception('cant be emphty');
//     _jumlah = val;
//   }
// }

// void cetakLaporan(List<ProdukTerjual> listProduk){
//   for (var p in listProduk) {
//     int total = p.jumlah * p.harga;
//     String totalFormatted = p.formatter.format(total);
//     print('Nama Produk    : ${p.name}');
//     print('Jumlah Terjual : ${p.jumlah}');
//     print('Total          : $totalFormatted');
//     print('----------------------------');
//   }
// }

// List<ProdukTerjual> filterProdukTerlaris(List<ProdukTerjual>produk){
//   return produk.where((p) => p.jumlah > 10).toList();
// }

// //option fitur tambahan
// String formatNamaproduk(List<String> namaList){
//   if(namaList.isEmpty) return '';
//   if(namaList.length == 1) return namaList.first;
//   if(namaList.length == 2) return '${namaList[0]} dan ${namaList[1]}';

//   // Jika lebih dari 2
//   // ignore: prefer_interpolation_to_compose_strings
//   return namaList.sublist(0, namaList.length - 1).join(', ') +' dan ${namaList.last}';
// }

// void main(){
//   final daftarProduk = [
//     ProdukTerjual('Ayam', 32900, 21),
//     ProdukTerjual('Daging', 127450, 6),
//     ProdukTerjual('Telor Ayam isi 24', 39200, 14),
//     ProdukTerjual('Sirup Marjan isi 12', 18900, 8),
//     ProdukTerjual('Biskuit Konguan', 162900, 3),
//   ];

//   final produkTerlaris = filterProdukTerlaris(daftarProduk);

//   cetakLaporan(produkTerlaris);

//   final namaProduk = produkTerlaris.map((p) => p.name).toList();
//   final teksTerlaris = formatNamaproduk(namaProduk);//option

//   print('Produk terlaris ialah $teksTerlaris');//option
// }

//soal4
// class Warga {
//   String _nama;
//   int _usia;
//   int _anggotaKeluarga;

//   Warga(this._nama, this._usia,this._anggotaKeluarga);

//   String get nama => _nama;
//   set nama (String val){
//     if(val.isEmpty)throw Exception('Tidak Boleh Kosong');
//     _nama = val;
//   }
//   int get usia => _usia;
//   set usia (int val){
//     if(val <= 0)throw Exception('Tidak boleh nol');
//     _usia = val;
//   }
//   int get anggotaKeluarga => _anggotaKeluarga;
//   set anggotaKeluarga (int val){
//     if(val <= 0)throw Exception('Tidak boleh nol');
//     _anggotaKeluarga = val;
//   }

//   void info(){
//     print('Nama             : $_nama');
//     print('Usia             : $_usia');
//     print('Anggota Keluarga : $_anggotaKeluarga');
//     print('-------------------------');
//   }
// }

// class WargaKost extends Warga{
//   int _masaTinggalBulan;

//   WargaKost(String nama,int usia,int anggotaKeluarga,this._masaTinggalBulan) : super(nama,usia,anggotaKeluarga);

//   int get masaTinggalBulan => _masaTinggalBulan;
//   set masaTinggalBulan (int val){
//     if(val <= 0)throw Exception('Tidak boleh nol');
//     _masaTinggalBulan = val;
//   }

//   @override
//   void info(){
//     print('Nama             : $_nama');
//     print('Usia             : $_usia');
//     print('Anggota Keluarga : $_anggotaKeluarga');
//     print('Masa Tinggal     : $_masaTinggalBulan Bulan');
//     print('-------------------------------------------');
//   }
// }

// void tampilkanData(List<Warga> data){
//   print('===Data RT 03===');
//   for (var warga in data) {
//     warga.info();
//   }
// }

// void main(){
//   var wargaTetap1 = Warga('Pak Joko', 45, 4);
//   var wargaTetap2 = Warga('Bu Rini', 38, 3);

//   // Daftar warga kost
//   var wargaKost1 = WargaKost('Andi', 22, 1, 6);
//   var wargaKost2 = WargaKost('Siti', 24, 1, 3);

//   // Gabungkan semua ke dalam satu list
//   List<Warga> semuaWarga = [wargaTetap1, wargaTetap2, wargaKost1, wargaKost2];

//   tampilkanData(semuaWarga);
// }

enum JenisKursus { Flutter, UIDesign, DataScience }

class PesertaKursus {
  String _nama;
  JenisKursus _kursus;
  double _skor;

  PesertaKursus(this._nama, this._kursus, this._skor);

  String get nama => _nama;
  set nama(String val) {
    if (val.isEmpty) throw Exception('Tidak boleh kosonh');
    _nama = val;
  }

  JenisKursus get kursus => _kursus;
  double get skor => _skor;
  set skor(double value) {
    if (value >= 0.0 && value <= 100.0) {
      _skor = value;
    } else {
      throw Exception('Skor harus antara 0.0 hingga 100.0');
    }
  }
}

String evaluasi(PesertaKursus p) {
  if (p.skor >= 85) {
    return 'Lulus dengan Baik';
  } else if (p.skor >= 70) {
    return 'Lulus';
  } else {
    return 'Belum Lulus';
  }
}

void main(){
  var pesertaList = <PesertaKursus>[
    PesertaKursus('Bagas', JenisKursus.Flutter, 89.80),
    PesertaKursus('Lysa', JenisKursus.DataScience, 86.95),
    PesertaKursus('Sella', JenisKursus.DataScience, 88.95),
    PesertaKursus('Manda', JenisKursus.Flutter, 84.95),
    PesertaKursus('Lili', JenisKursus.UIDesign, 44.95),
    PesertaKursus('Tirta', JenisKursus.Flutter, 74.95),
    PesertaKursus('Lili', JenisKursus.UIDesign, 68.95),
  ];

  for (var p in pesertaList) {
    print('Nama   : ${p.nama}');
    print('Kursus : ${p.kursus.name}');
    print('Status : ${evaluasi(p)}');
    print('--------------------------');
  }
}