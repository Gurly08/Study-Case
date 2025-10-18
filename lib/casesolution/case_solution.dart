//🎯 Case 1: Validasi Password (Control Flow & Functions)
// bool validatePassword(String password) {
//   // Validasi panjang
//   if (password.isEmpty || password.length < 8) {
//     throw ('Password minimal 8 karakter!');
//   }

//   // Validasi kombinasi angka dan huruf
//   final hasLetter = password.contains(RegExp(r'[a-zA-Z]'));
//   final hasNumber = password.contains(RegExp(r'[0-9]'));

//   return hasLetter && hasNumber;
// }

// void main() {
//   try {
//     print(validatePassword('Dart1234')); // true
//     print(validatePassword('dart'));     // throws Exception
//   } catch (e) {
//     print('Error: $e');
//   }
// }

//🎯 Case 2: Konversi Waktu (Functions & Operators)
// String formatTime(int totalSeconds) {
//   final hours = totalSeconds ~/ 3600;
//   final minutes = (totalSeconds % 3600) ~/ 60;
//   final seconds = totalSeconds % 60;

//   return '${hours.toString().padLeft(2, '0')}:'
//          '${minutes.toString().padLeft(2, '0')}:'
//          '${seconds.toString().padLeft(2, '0')}';
// }

// void main() {
//   print(formatTime(123457)); // 01:01:01
// }

//🎯 Case 3: Filter List (Collections & Null Safety)
// List<Map<String, dynamic>> filterProducts(
//   List<Map<String, dynamic>> products, 
//   double minPrice,
// ) {
//   return products.where((product) {
//     final price = product['price'] as double?;
//     return price != null && price >= minPrice;
//   }).toList();
// }//

// void main() {
//   final products = [
//     {'name': 'Laptop', 'price': 1000.0},
//     {'name': 'Mouse', 'price': 20.5},
//     {'name': 'Keyboard', 'price': 1208.0},
//   ];

//   print(filterProducts(products, 1000.0)); 
//   // Output: [{'name': 'Laptop', 'price': 1000.0}, {'name': 'Mouse', 'price': 20.5}]
// }

//🎯 Case 4: Kalkulator Sederhana (Control Flow & Functions)
// double calculate(double a, double b, String operator) {
//   switch (operator) {
//     case '+':
//       return a + b;
//     case '-':
//       return a - b;
//     case '*':
//       return a * b;
//     case '/':
//       if (b == 0) throw Exception('Pembagian oleh nol!');
//       return a / b;
//     default:
//       throw Exception('Operator tidak valid!');
//   }
// }

// void main() {
//   try {
//     print(calculate(10, 2, '+')); // 12.0
//     print(calculate(25, 25, '/'));  // throws Exception
//   } catch (e) {
//     print('Error: $e');
//   }
// }

//🎯 Case 5: Hitung Frekuensi Kata (Collections & Functions)
// Map<String, int> countWords(String text) {
//   final words = text.toLowerCase().split(RegExp(r'\W+'));
//   final wordCount = <String, int>{};

//   for (final word in words) {
//     if (word.isNotEmpty) {
//       wordCount[word] = (wordCount[word] ?? 0) + 1;
//     }
//   }

//   return wordCount;
// }

// void main() {
//   print(countWords('Di sebuah warung kecil pinggir jalan, Bagas, Bagas si penjual kopi, Bagas yang setiap pagi menyapa pelanggan dengan senyum hangatnya, Bagas yang selalu berkata, “Kopi! Kopi! Kopi pagi bikin hati berani!”, tetap setia menyajikan kopi walau hujan turun deras, karena bagi Bagas, kopi dan pagi, kopi dan senyum, kopi dan hidup, adalah satu.'));
// }