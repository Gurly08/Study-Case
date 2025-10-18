import 'package:flutter/material.dart';
import 'package:learn_flutter/experiment/exp3_casher/models/item_models.dart';
import 'package:provider/provider.dart';
import 'package:learn_flutter/experiment/utils/formatter.dart'; // ✅ pakai formatter global
import '../routes/auth_provider.dart';
import '../routes/cashier_provider.dart';

class GudangScreen extends StatefulWidget {
  const GudangScreen({super.key});

  @override
  State<GudangScreen> createState() => _GudangScreenState();
}

class _GudangScreenState extends State<GudangScreen> {
  List<DropdownMenuItem<String>> _buildKategoriItems(BuildContext context) {
    return Item.getCategories(context).map((kategori) {
      return DropdownMenuItem<String>(
        value: kategori['value'] as String,
        child: Text('${kategori['icon']} ${kategori['label']}'),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final kasir = Provider.of<KasirProvider>(context);

    final sortedBarang = [...kasir.daftarBarang]..sort((a, b) {
      final isALow = a.stokAvailable < 10 ? 0 : 1;
      final isBLow = b.stokAvailable < 10 ? 0 : 1;
      return isALow.compareTo(isBLow);
    });

    return Scaffold(
      drawer: _buildDrawer(context),
      appBar: AppBar(title: const Text('Gudang Barang')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            _buildHeaderRow(),
            const Divider(),
            Expanded(
              child: ListView.builder(
                itemCount: sortedBarang.length,
                itemBuilder: (context, index) {
                  final item = sortedBarang[index];
                  final isLowStock = item.stokAvailable < 10;

                  return Dismissible(
                    key: Key(item.nama), // pastikan key unik
                    direction:
                        DismissDirection.horizontal, // swipe dari kanan ke kiri
                    background: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        color: Colors.red[300],
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                    ),
                    onDismissed: (direction) {
                      final removedItem = item;
                      final realIndex = Provider.of<KasirProvider>(
                        context,
                        listen: false,
                      ).daftarBarang.indexOf(item);
                      _hapusBarang(context, realIndex, removedItem);
                    },
                    child: Card(
                      color: isLowStock ? Colors.red[100] : null,
                      child: ListTile(
                        title: Text(
                          item.nama,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${item.getKategoriInfo(context)['label']} ${item.getKategoriInfo(context)['icon']}',
                            ),
                            Text(formatter.format(item.harga)),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Stok: ${item.stokAvailable}\nTerjual: ${item.stokTerjual}',
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed:
                                  () => _showEditBarangDialog(context, item),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showFormTambahBarang(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.blue),
            child: Consumer<AuthProvider>(
              builder: (context, auth, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Kasir Kita',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Hallo, ${auth.name ?? "User"}',
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                );
              },
            ),
          ),
          ListTile(
            leading: const Icon(Icons.point_of_sale),
            title: const Text('Kasir'),
            onTap: () => Navigator.pushReplacementNamed(context, '/kasir'),
          ),
          ListTile(
            leading: const Icon(Icons.receipt_long),
            title: const Text('Log Selling'),
            onTap: () => Navigator.pushReplacementNamed(context, '/log'),
          ),
          ListTile(
            leading: const Icon(Icons.warehouse),
            title: const Text('Gudang'),
            onTap: () => Navigator.pushReplacementNamed(context, '/gudang'),
          ),
          ListTile(
            leading: const Icon(Icons.bar_chart_outlined),
            title: const Text('Dashboard'),
            onTap: () => Navigator.pushReplacementNamed(context, '/dashboard'),
          ),
          ListTile(
            leading: const Icon(Icons.category_outlined),
            title: const Text('Category'),
            onTap: () => Navigator.pushReplacementNamed(context, '/category'),
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('Manajemen User'),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/users');
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              authProvider.logout();
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween, // Mengatur jarak antar item
      children: const [
        SizedBox(width: 25), // Jarak di sisi kiri
        Expanded(
          flex: 3,
          child: Text('Barang', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
        // Hapus SizedBox(width: 1100) yang menyebabkan overload
        Expanded(
          flex: 4,
          child: Text(
            'Info Stok',
            style: TextStyle(fontWeight: FontWeight.bold),
            textAlign:
                TextAlign
                    .right, // Rata kanan agar sejajar dengan info stok di bawahnya
          ),
        ),
        SizedBox(width: 8), // Jarak di sisi kanan
      ],
    );
  }

  void _showFormTambahBarang(BuildContext context) {
    final kasir = Provider.of<KasirProvider>(context, listen: false);
    final namaController = TextEditingController();
    final hargaController = TextEditingController();
    final stokController = TextEditingController();
    String? kategoriDipilih;

    // Inisialisasi dengan kategori pertama yang valid
    final validCategories = Item.getCategories(context);
    if (validCategories.isNotEmpty) {
      kategoriDipilih = validCategories.first['value'] as String?;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder:
          (context) => Padding(
            padding: MediaQuery.of(context).viewInsets,
            child: StatefulBuilder(
              builder:
                  (context, setState) => Padding(
                    padding: const EdgeInsets.all(16),
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        const Text(
                          'Tambah Barang Baru',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: namaController,
                          decoration: const InputDecoration(
                            labelText: 'Nama Barang',
                          ),
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: kategoriDipilih,
                          decoration: const InputDecoration(
                            labelText: 'Kategori',
                          ),
                          items: _buildKategoriItems(context),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => kategoriDipilih = val);
                            }
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Pilih kategori';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 12),
                        TextField(
                          controller: hargaController,
                          decoration: const InputDecoration(
                            labelText: 'Harga Satuan',
                          ),
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: stokController,
                          decoration: const InputDecoration(
                            labelText: 'Jumlah Stok Awal',
                          ),
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            // Validasi kategori
                            if (kategoriDipilih == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Pilih kategori terlebih dahulu',
                                  ),
                                ),
                              );
                              return;
                            }

                            // Validasi lainnya
                            final nama = namaController.text.trim();
                            final harga =
                                int.tryParse(hargaController.text) ?? 0;
                            final stok = int.tryParse(stokController.text) ?? 0;

                            if (nama.isEmpty || harga <= 0 || stok <= 0) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Isi semua field dengan benar'),
                                ),
                              );
                              return;
                            }

                            // Pastikan kategori valid
                            if (!validCategories.any(
                              (cat) => cat['value'] == kategoriDipilih,
                            )) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Kategori tidak valid')),
                              );
                              return;
                            }

                            // Tambahkan barang baru
                            kasir.buatBarangBaru(
                              context: context,
                              nama: nama,
                              kategori: kategoriDipilih!,
                              harga: harga,
                              stok: stok,
                            );

                            Navigator.pop(context);
                          },
                          child: const Text('Add New Barang'),
                        ),
                      ],
                    ),
                  ),
            ),
          ),
    );
  }

  void _showEditBarangDialog(BuildContext context, Item item) {
    final namaController = TextEditingController(text: item.nama);
    final hargaController = TextEditingController(text: item.harga.toString());
    final stokController = TextEditingController(text: '0');
    String kategoriDipilih = item.kategori;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Barang'),
          content: StatefulBuilder(
            builder: (context, setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: namaController,
                      decoration: const InputDecoration(labelText: 'Nama'),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: kategoriDipilih,
                      decoration: const InputDecoration(labelText: 'Kategori'),
                      items: _buildKategoriItems(context),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => kategoriDipilih = val);
                        }
                      },
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: hargaController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Harga Satuan',
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: stokController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Tambah Stok',
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                final newNama = namaController.text.trim();
                final newKategori = kategoriDipilih;
                final newHarga =
                    int.tryParse(hargaController.text) ?? item.harga;
                final tambahanStok = int.tryParse(stokController.text) ?? 0;

                // Validasi input
                if (newNama.isEmpty || newHarga <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Nama dan harga harus valid')),
                  );
                  return;
                }

                // Validasi kategori
                final validCategories = Item.getCategories(context);
                if (!validCategories.any(
                  (cat) => cat['value'] == newKategori,
                )) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Kategori tidak valid')),
                  );
                  return;
                }

                // Update item secara langsung
                item.nama = newNama;
                item.kategori = newKategori;
                item.harga = newHarga;
                item.stokAvailable += tambahanStok;

                Navigator.pop(context);

                // Tampilkan feedback
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Barang berhasil diperbarui')),
                );
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  void _hapusBarang(BuildContext context, int index, Item removedItem) {
    final kasir = Provider.of<KasirProvider>(context, listen: false);
    kasir.daftarBarang.removeAt(index);
    setState(() {});

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: const Text('Barang dihapus dari gudang!'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            kasir.daftarBarang.insert(index, removedItem);
            setState(() {});
          },
        ),
      ),
    );
  }
}
