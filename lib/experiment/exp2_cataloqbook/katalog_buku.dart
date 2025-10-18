import 'package:flutter/material.dart';
import 'package:learn_flutter/experiment/exp2_cataloqbook/book_data.dart';
import 'book_model.dart';

class DaftarBukuPage extends StatefulWidget {
  @override
  _DaftarBukuPageState createState() => _DaftarBukuPageState();
}

class _DaftarBukuPageState extends State<DaftarBukuPage> {
  List<Buku> semuaBuku = daftarBuku;

  int? tahunDipilih;
  int halaman = 0;
  final int bukuPerHalaman = 6;

  List<Buku> get daftarFilter {
    if (tahunDipilih == null) return semuaBuku;
    return semuaBuku.where((b) => b.tahun == tahunDipilih!).toList();
  }

  List<Buku> get daftarTampil {
    int awal = halaman * bukuPerHalaman;
    return daftarFilter.skip(awal).take(bukuPerHalaman).toList();
  }

  List<int> get daftarTahunUnik {
    return semuaBuku.map((b) => b.tahun).toSet().toList()..sort();
  }

  bool get bisaMaju => (halaman + 1) * bukuPerHalaman < daftarFilter.length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Katalog Buku')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header & Dropdown Filter
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Silakan Filter Bukunya",
                    style: TextStyle(fontSize: 16),
                  ),
                  DropdownButton<int?>(
                    hint: Text('Pilih Tahun'),
                    value: tahunDipilih,
                    items: [
                      DropdownMenuItem(child: Text('Semua Tahun'), value: null),
                      ...daftarTahunUnik.map((tahun) {
                        return DropdownMenuItem(
                          child: Text('$tahun'),
                          value: tahun,
                        );
                      }).toList(),
                    ],

                    onChanged: (val) {
                      setState(() {
                        tahunDipilih = val;
                        halaman = 0;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 16),

              // List Buku
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: daftarTampil.length,
                itemBuilder: (context, index) {
                  final buku = daftarTampil[index];
                  return ListTile(
                    title: Text(buku.judul),
                    subtitle: Text('Penulis: ${buku.penulis}'),
                    trailing: Text('${buku.tahun}'),
                  );
                },
              ),

              SizedBox(height: 16),

              // Pagination
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back),
                    onPressed:
                        halaman > 0
                            ? () {
                              setState(() {
                                halaman--;
                              });
                            }
                            : null,
                  ),
                  Text('Halaman ${halaman + 1}'),
                  IconButton(
                    icon: Icon(Icons.arrow_forward),
                    onPressed:
                        bisaMaju
                            ? () {
                              setState(() {
                                halaman++;
                              });
                            }
                            : null,
                  ),
                ],
              ),

              // Jumlah buku tampil
              SizedBox(height: 10),
              Text('Jumlah buku: ${daftarFilter.length}'),
            ],
          ),
        ),
      ),
    );
  }
}
