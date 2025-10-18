// //soal1,3,& 4
// class Mahasiswa {
//   String nama;
//   String nim;
//   String fakultas;
//   double ipk;

//   Mahasiswa(this.nama, this.nim, this.fakultas, this.ipk);

//   void validateIpk(double ipk){
//     try {
//       if (ipk >= 4.0) {
//         throw Exception('Inputan Kamu Tidak Valid!');
//       }
//       if (ipk < 0) {
//         throw Exception('Inputan Kamu Tidak Valid!');
//       }
//       print('Selamat Kamu LULUS Dengan IPK: $ipk');
//     } catch (e) {
//       print('Error: $e');
//     }
//   }

//   void tampilkanInfo() {
//     print('Universitas Esa Unggul');
//     print('===DATA MAHASISWA====');
//     print('Nama: $nama');
//     print('Nim: $nim');
//     print('Fakultas: $fakultas');
//     print('IPK: $ipk');
//   }
// }

// Mahasiswa createMahasiswa(String nama, String nim, String fakultas, double ipk){
//   return Mahasiswa(nama, nim, fakultas, ipk);
// }

// void main() {
//   var mhs1 = createMahasiswa('Bagas', '20200801166', 'Ilmu Komputer', 3.73);
//   var mhs2 = createMahasiswa('Sarah', '20200800066', 'Ilmu Komputer', 3.53);

//   mhs1.tampilkanInfo();
//   mhs1.validateIpk(mhs1.ipk);
//   mhs2.tampilkanInfo();
//   mhs2.validateIpk(mhs2.ipk);
// }

//
//soal2
// class Buku{
//   String judul;
//   String penulis;
//   int tahunTerbit;
//   String norak;

//   Buku(
//     this.judul,
//     this.penulis,
//     this.tahunTerbit,
//     this.norak,
//   );

//   void dataBuku(){
//     print('====Data Buku Perpus===');
//     print('Judul       :$judul');
//     print('Penulis     :$penulis');
//     print('Tahun Terbit:$tahunTerbit');
//     print('Nomor Rak   :$norak');
//   }
// }

// void main(){
//   List<Buku> daftarBuku = [
//     Buku('Fairy', 'TinkerWell', 2002, 'A17'),
//     Buku('Imagine', 'JuanCarl', 2010, 'I24'),
//     Buku('Fly on a Sky', 'JamesSku', 2018, 'F35'),
//   ];
//   for (var buku in daftarBuku) {
//     buku.dataBuku();
//   }
// }

//soal 5
// void dataTransaction(Map<String, dynamic> trx) {
//   var produk = trx['produk'];
//   var harga = trx['harga'];
//   var jumlah = trx['jumlah'];
//   var total = harga * jumlah;

//   print('Produk: $produk');
//   print('Harga: $harga');
//   print('Jumlah: $jumlah');
//   print('Total: $total');
//   print('---');
// }


// void main(){
//   List <Map<String, dynamic>> transaksi = [
//     {
//       'produk':'Ayam goreng',
//       'harga': 9800,
//       'jumlah': 12,
//     },
//     {
//       'produk':'Rendang',
//       'harga': 12500,
//       'jumlah': 8,
//     },
//     {
//       'produk':'Baso Urat',
//       'harga': 15200,
//       'jumlah': 12,
//     },
//   ];
//   num totalKeseluruhan = 0;
//   for (var trx in transaksi) {
//     dataTransaction(trx);
//     totalKeseluruhan += trx['harga'] * trx['jumlah']; 
//   }
//   print('Total Semua Transaksi: Rp$totalKeseluruhan');
// }