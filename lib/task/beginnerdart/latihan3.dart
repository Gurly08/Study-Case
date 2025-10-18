//soal1
// void main() {
//   List<int> nilai = [80, 90, 75, 85];
//   for (int i = 0; i < nilai.length; i++) {
//     print('Nilai ke-${i + 1}: ${nilai[i]}');
//   }
//   double rataRata = hitungRataRata(nilai);
//   print('Nilai Rata-Rata: $rataRata');
// }

// double hitungRataRata(List<int> data){
//   int total = data.reduce((a,b) => a+b);
//   return total/data.length;
// }

//soal2
// void absensiSiswa(String? nama, String? kelas, int? noAbsen, bool? ishadir) {
//   print(
//     'Nama   : ${nama  ?? 'Belum Diisi'}\n'
//     'Kelas  : ${kelas ?? 'Belum Diisi'}\n'
//     'Noabsen: ${noAbsen ?? 'Belum Diisi'}'
//   );

//   if (ishadir == true) {
//     print('Status : Hadir');
//   } else if (ishadir == false) {
//     print('Status :Tidak Hadir');
//   } else {
//     print('Status :Belum Diisi');
//   }
// }

// void main() {
//   absensiSiswa(
//     'Bagas',
//     '12TKJ',
//     8,
//     true,
//   );
//   absensiSiswa(
//     'Shanaz',
//     '12AK',
//     null,
//     false,
//   );
// }

//soal3
// void tampilkanUser(Map<String, dynamic> user){
//   user.forEach((key, value) {
//     print('$key: $value');
//   });
// }

// void main() {
//   Map<String, dynamic> user = {
//     'nama': 'Bagas',
//     'usia': 25,
//     'email':'bagas.dj89@gmail.com'
//   };

//   tampilkanUser(user);
// }

//soal 4
// Future<void> cekBayar(int? jumlah) async {
//   if (jumlah == null) {
//     print('Jumlah belum diisi');
//     return;
//   }
//   if (jumlah <= 0) {
//     print('Jumlah Tidak Valid!');
//     return;
//   }

//   await Future.delayed(Duration(seconds: 2));
//   print("Pembayaran sukses: Rp$jumlah");
// }

// void main(){
//   cekBayar(1500000);
//   cekBayar(0);
//   cekBayar(null);
// }

//soal5
// void main() {
//   Set<String> hobi = {'Membaca', 'Menulis', 'Memasak', 'Olahraga'};
//   print('\nnama hobi:');
//   for (var nama in hobi) {
//     print(nama);
//   }
// }
