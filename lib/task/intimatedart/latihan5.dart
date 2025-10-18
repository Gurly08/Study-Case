//latihan Intermediate Level 3

//soal1
// abstract class Akses {
//   void login();
// }

// mixin KeamananBiometrik {
//   void scanSidikJari() => print("🔒 Autentikasi sidik jari...");
// }

// class Admin with KeamananBiometrik implements Akses {
//   final String nama;
//   Admin(this.nama);

//   @override
//   void login() => print('👩‍💼 Admin $nama login ke sistem.');
// }

// class Staff with KeamananBiometrik implements Akses {
//   final String nama;
//   Staff(this.nama);

//   @override
//   void login() => print('👨‍💼 Staff $nama login ke sistem.');
// }

// class Tamu implements Akses {
//   final String nama;
//   Tamu(this.nama);

//   @override
//   void login() => print("👨‍🎓 Tamu $nama login (akses terbatas)");
// }

// void main() {
//   var user1 = Admin('Selly');
//   var user2 = Staff('Septi');
//   var user3 = Tamu('James');

//   user1.login();
//   user1.scanSidikJari();

//   user2.login();
//   user2.scanSidikJari();

//   user3.login();
// }

// //soal2
// List<Map<String, dynamic>> mahasiswa = [
//   {'nama': 'Rudi', 'nilai': [80, 75, 90]},
//   {'nama': 'Tari', 'nilai': [88, 92, 85]},
// ];

// Map<String, dynamic> hitungTerbaik(List<Map<String, dynamic>> mahasiswa) {
//   String namaTerbaik = '';
//   double rataTertinggi = 0;

//   for (var mhs in mahasiswa) {
//     List<int> nilai = List<int>.from(mhs['nilai']);
//     var total = nilai.reduce((a, b) => a + b);
//     var rata = total / nilai.length;

//     if (rata > rataTertinggi) {
//       rataTertinggi = rata;
//       namaTerbaik = mhs['nama'];
//     }
//   }

//   return {
//     'nama': namaTerbaik,
//     'rata': rataTertinggi,
//   };
// }

// void main() {
//   var hasil = hitungTerbaik(mahasiswa);
//   print(
//     'Mahasiswa terbaik: ${hasil['nama']} (rata-rata: ${(hasil['rata'] as double).toStringAsFixed(1)})',
//   );
// }

//soal3
// void main() {
//   List<String> kontak = [
//     "[CL-001] Nama: Raka | Email: raka@mail.com",
//     "[CL-002] Nama: Yuni | Email: yunimail.com",
//   ];

//   RegExp validateContact = RegExp(r'\[(CL-\d+)\] Nama: (.+?) \| Email: (.+)');
//   RegExp validateEmail = RegExp(r'^[\w\.-]+@[\w\.\-]+\.\w{2,}$');

//   for (var line in kontak) {
//     final match = validateContact.firstMatch(line);
//     if(match != null){
//       String id = match.group(1)!;
//       String nama = match.group(2)!;
//       String email = match.group(3)!;

//       if (validateEmail.hasMatch(email)) {
//         print('ID: $id | Nama: $nama | Email: $email');
//       }
//     }
//   }
// }

//soal4
// Future<void> cekServer(String name, String status)async{
//   await Future.delayed(Duration(seconds: 2));

//   if(status == "maintenance"){
//     throw Exception('❌ $name sedang dalam maintenance');
//   }

//   print('✅ $name Berhasil Terhubung');
// }

// void main()async{
//   //buat nilai yang disimpan di variabel dulu buat di uji gunain try catch
//   var listOfServer = [
//     {'nama': 'Server Jakarta', 'status': 'active'},
//     {'nama': 'Server Surabaya', 'status': 'maintenance'},
//     {'nama': 'Server Kalimantan', 'status': 'active'},
//   ];

//   for (var server in listOfServer) {
//     try {
//       await cekServer(server['nama']!, server['status']!);
//     } catch (e) {
//       print(e);
//     }
//   }
// }

//soal5
class Produk {
  String nama;
  int stok;
  Produk(this.nama, this.stok);
}

void main(){
  Map<String, Produk> gudang = {
    "BR001": Produk("Kopi", 10),
    "BR002": Produk("Teh", 2),
  };

  print("🔍 Produk dengan stok kritis:");
  for (var item in gudang.entries) {
    if (item.value.stok < 5) {
      print("- ${item.value.nama} (Stok: ${item.value.stok})");
    }
  }
}
