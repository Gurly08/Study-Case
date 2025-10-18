//jawaban nomor 1 **Tema**: Konversi Suhu
// void main() {
//   final List<double> celsiusList = [30.0, -5.0];

//   for (final celsius in celsiusList) {
//     final fahrenheit = (celsius * 9 / 5) + 32;
//     print('$celsius°C = $fahrenheit°F');
//   }
// }


//jawaban nomor 2 **Tema**: Cek Bilangan Ganjil/Genap
void checkOddEven(int number) {
  if (number == 0) {
    print('Angka nol');
  } else {
    final jenis = (number % 2 == 0) ? 'genap' : 'ganjil';
    // final tanda = (number < 0) ? ' negatif' : '';
    print('$number adalah $jenis');
  }
}


void main() {
  checkOddEven(-2);
  checkOddEven(-9);
}

// //nomor 3 **Tema**: Operasi List
// void main() {
//   List<int> grades = [85, 90, 78, 92, 88];
//   int maximum = grades.reduce((a,b) => a > b ? a : b);

//   int minimum = grades.reduce((a,b) => a < b ? a : b);

//   double average = grades.reduce((a,b) => a + b) / grades.length;

//   print('Nilai Maksimum: $maximum');
//   print('Nilai Minimum: $minimum');
//   print('Rata-rata: $average'); // Output: Rata-rata: 86.25
// }

// //nomor 4 **Tema**: Handle Null input
// String greetUser(String? name, int? age) {
//   return
//    'Hallo, ${name ?? 'Pengguna'}\n'
//    'Umur kamu: ${age ?? 'umur tidak diketahui'}'
//   ;

// }

// void main() {
//   print(greetUser('ayu', 30));
//   print(greetUser(null, null));
//   print(greetUser('bagas', 23));
// }

// //nomor 5 **Tema**: Validasi Input  
// void validateInput(dynamic input) {
//   try {
//     // Cek dulu kalau input bukan int dan berupa String (bukan angka)
//     if (input is! int && input is String) {
//       throw Exception('Harus angka');
//     }

//     // Cek kalau input adalah angka 0 secara spesifik
//     if (input == 0) {
//       throw Exception('Angka harus > 0');
//     }

//     // Cek kalau input adalah angka negatif
//     if (input is int && input < 0) {
//       throw Exception('Input harus angka positif!');
//     }

//     // Kalau semua valid
//     print('Valid: $input');
//   } catch (e) {
//     print('Error: $e');
//   }
// }

// void main() {
//   validateInput(100);         
//   validateInput(-25);         
//   validateInput(0);          
//   validateInput('Bagas'); 
// }
