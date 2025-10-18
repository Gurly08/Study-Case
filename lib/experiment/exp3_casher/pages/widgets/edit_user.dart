// lib/experiment/exp3_casher/pages/edit_user_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/auth_model.dart';
import '../../routes/auth_provider.dart';
import '../../routes/usermanage_provider.dart'; // TAMBAHKAN IMPORT INI

class EditUserScreen extends StatefulWidget {
  final String userId;
  
  const EditUserScreen({super.key, required this.userId});

  @override
  State<EditUserScreen> createState() => _EditUserScreenState();
}

class _EditUserScreenState extends State<EditUserScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  String _role = 'kasir';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final userManageProvider = Provider.of<UserManageProvider>(context, listen: false); // GUNAKAN UserManageProvider
    final user = userManageProvider.getUserById(widget.userId);
    
    if (user != null) {
      _nameController.text = user.name;
      _emailController.text = user.email;
      _role = user.role;
    }
  }

  @override
  Widget build(BuildContext context) {
    final userManageProvider = Provider.of<UserManageProvider>(context); // GUNAKAN UserManageProvider
    final user = userManageProvider.getUserById(widget.userId);

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text('User tidak ditemukan')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit User'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                final updatedUser = User(
                  id: user.id,
                  name: _nameController.text,
                  email: _emailController.text,
                  password: user.password, // Tetap password lama
                  role: _role,
                );
                
                final success = await userManageProvider.updateUser(updatedUser); // GUNAKAN userManageProvider
                if (success) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('User berhasil diupdate'),
                      backgroundColor: Colors.green,
                    ),
                  );
                } else {
                  // Tampilkan error jika update gagal
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(userManageProvider.error ?? 'Gagal mengupdate user'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (value) {
                  // Gunakan validator dari AuthProvider atau buat validator sederhana
                  final authProvider = Provider.of<AuthProvider>(context, listen: false);
                  return authProvider.validateEmail(value);
                },
              ),
              DropdownButtonFormField<String>(
                value: _role,
                items: const [
                  DropdownMenuItem(value: 'kasir', child: Text('Kasir')),
                  DropdownMenuItem(value: 'owner', child: Text('Owner')),
                ],
                onChanged: user.role != 'owner' // Tidak bisa ubah role owner
                    ? (value) {
                        setState(() {
                          _role = value!;
                        });
                      }
                    : null,
                decoration: const InputDecoration(labelText: 'Role'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}