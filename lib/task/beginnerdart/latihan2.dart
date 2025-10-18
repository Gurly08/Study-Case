//soal1
// void main() {
//   final String nama = 'Bagas';
//   final String? hobi = null;
//   int umur = 25;
//   double tinggi = 170.5;
//   bool isPelajar = false;

//   print('Nama: $nama');
//   print('Umur: $umur tahun');
//   print('Tinggi: $tinggi cm');
//   print('Pelajar? $isPelajar');
//   print(hobi ?? 'Tidak ada hobi');
// }

//soal2
// void validateGrades(int? skor) {
//   if (skor == null) {
//     print('Skor belum diisi');
//   } else if (skor >= 80) {
//     print('Lulus dengan nilai A');
//   } else if (skor >= 60) {
//     print('Lulus dengan nilai B');
//   } else if (skor >= 50) {
//     print('Lulus dengan nilai c/harus remedial');
//   } else if (skor < 40) {
//     print('Perlu Remedial!');
//   } else {
//     print('Tidak Lulus');
//   }
// }

// void main() {
//   validateGrades(20);
//   validateGrades(58);
//   validateGrades(65);
//   validateGrades(82);
//   validateGrades(100);
// }

//soal3
// void printStok(Map<String, int> stok){
//   stok.forEach((key, value) {
//     print('$key: $value pcs');
//   });
// }
// void main() {
//   Map<String, int> stok = {
//     'Buku': 12,
//     'Pulpen': 20,
//     'Penghapus': 5,
//     'Kertas':4,
//   };

//   printStok(stok);
// }

// //soal4
// Future <void> login(String? username, String? password)async{
//   if (username == null || password == null) {
//     print('Username atau password tidak boleh kosong');
//     return;
//   }
//   await Future.delayed(Duration(seconds: 1));
//   print('Selamat Login anda berhasil');
// }
//
// void main() {
//   login('Bagas', '0880202');
// }

//soal5
// void validateAge(dynamic input) {
//   try {
//     if (input is! int || input < 0) {
//       throw Exception('Umur tidak valid!');
//     }
//     if (input == 0) {
//       throw Exception('Umur tidak boelh nol!');
//     }
//     if (input > 150) {
//       throw Exception('Umur ga masuk akal!');
//     }
//     print('Umur valid: $input tahun');
//   } catch (e) {
//     print('Error: $e');
//   }
// }

// void main() {
//   validateAge(0);
//   validateAge(-3);
//   validateAge(10);
//   validateAge(150);
//   validateAge(183);
// }

