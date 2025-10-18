// category_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/category_models.dart';
import '../routes/auth_provider.dart';
import '../routes/category_provider.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      drawer: Drawer(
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
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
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
              onTap:
                  () => Navigator.pushReplacementNamed(context, '/dashboard'),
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
      ),
      appBar: AppBar(title: const Text('Kelola Kategori')),
      body: Consumer<CategoryProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            itemCount: provider.categories.length,
            itemBuilder: (context, index) {
              final category = provider.categories[index];
              return ListTile(
                leading: Text(category.icon),
                title: Text(category.label),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed:
                          () => _showEditCategoryDialog(context, category),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed:
                          () => _showDeleteDialog(context, category.value),
                    ),
                  ],
                ),
                tileColor: Color(category.color).withOpacity(0.2),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _showAddCategoryDialog(context),
      ),
    );
  }

  void _showAddCategoryDialog(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final labelController = TextEditingController();
    final valueController = TextEditingController();
    final iconController = TextEditingController();
    Color selectedColor = Colors.red;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Tambah Kategori Baru'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: labelController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Kategori',
                    ),
                    validator: (value) => value!.isEmpty ? 'Harus diisi' : null,
                  ),
                  TextFormField(
                    controller: valueController,
                    decoration: const InputDecoration(
                      labelText: 'Value (unik)',
                    ),
                    validator: (value) => value!.isEmpty ? 'Harus diisi' : null,
                  ),
                  TextFormField(
                    controller: iconController,
                    decoration: const InputDecoration(labelText: 'Emoji Icon'),
                    validator: (value) => value!.isEmpty ? 'Harus diisi' : null,
                  ),
                  const SizedBox(height: 16),
                  const Text('Pilih Warna:'),
                  ColorPicker(
                    pickerColor: selectedColor,
                    onColorChanged: (color) => selectedColor = color,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  final newCategory = Category(
                    label: labelController.text,
                    value: valueController.text,
                    icon: iconController.text,
                    color: selectedColor.value,
                  );
                  Provider.of<CategoryProvider>(
                    context,
                    listen: false,
                  ).addCategory(newCategory);
                  Navigator.pop(context);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  void _showEditCategoryDialog(BuildContext context, Category category) {
    final formKey = GlobalKey<FormState>();
    final labelController = TextEditingController(text: category.label);
    final iconController = TextEditingController(text: category.icon);
    Color selectedColor = Color(category.color);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Kategori'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: labelController,
                    decoration: const InputDecoration(
                      labelText: 'Nama Kategori',
                    ),
                    validator: (value) => value!.isEmpty ? 'Harus diisi' : null,
                  ),
                  TextFormField(
                    controller: iconController,
                    decoration: const InputDecoration(labelText: 'Emoji Icon'),
                    validator: (value) => value!.isEmpty ? 'Harus diisi' : null,
                  ),
                  const SizedBox(height: 16),
                  const Text('Pilih Warna:'),
                  ColorPicker(
                    pickerColor: selectedColor,
                    onColorChanged: (color) => selectedColor = color,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  final updatedCategory = Category(
                    label: labelController.text,
                    value: category.value, // Value tidak bisa diubah
                    icon: iconController.text,
                    color: selectedColor.value,
                  );
                  Provider.of<CategoryProvider>(
                    context,
                    listen: false,
                  ).updateCategory(category.value, updatedCategory);
                  Navigator.pop(context);
                }
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteDialog(BuildContext context, String value) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Hapus Kategori'),
          content: const Text(
            'Apakah Anda yakin ingin menghapus kategori ini?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                Provider.of<CategoryProvider>(
                  context,
                  listen: false,
                ).deleteCategory(value);
                Navigator.pop(context);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }
}

// Simple Color Picker Widget
class ColorPicker extends StatelessWidget {
  final Color pickerColor;
  final ValueChanged<Color> onColorChanged;

  const ColorPicker({
    required this.pickerColor,
    required this.onColorChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children:
          [
            Colors.red,
            Colors.blue,
            Colors.green,
            Colors.orange,
            Colors.purple,
            Colors.pink,
            Colors.teal,
            Colors.amber,
          ].map((color) {
            return GestureDetector(
              onTap: () => onColorChanged(color),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color,
                  border: Border.all(
                    width: 2,
                    color:
                        pickerColor == color
                            ? Colors.black
                            : Colors.transparent,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            );
          }).toList(),
    );
  }
}
