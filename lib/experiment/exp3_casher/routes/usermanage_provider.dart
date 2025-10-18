import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import '../models/auth_model.dart';

class UserManageProvider with ChangeNotifier {
  late Box<User> _usersBox;

  String? _error;
  User? _currentUser; // optional, kalau mau simpan user aktif

  String? get error => _error;

  final DateFormat _dateFormatter = DateFormat('yyyy-MM-dd HH:mm:ss');

  // Init untuk buka box Hive
  Future<void> init() async {
    _usersBox = await Hive.openBox<User>('users');
  }

  // 1. Get all users
  List<User> getAllUsers() {
    try {
      return _usersBox.values.toList();
    } catch (e) {
      return [];
    }
  }

  // 2. Get user by ID
  User? getUserById(String id) {
    try {
      final now = DateTime.now();
      final formattedTime = _dateFormatter.format(now);
      print('[$formattedTime] Mencari user dengan ID: $id');

      return _usersBox.get(id);
    } catch (e) {
      final formattedTime = DateFormat('HH:mm:ss').format(DateTime.now());
      print('[$formattedTime] Error mencari user: ${e.toString()}');
      return null;
    }
  }

  // 3. Update user
  Future<bool> updateUser(User updatedUser) async {
    try {
      // Validasi email
      if (!_validateEmail(updatedUser.email)) {
        _error = 'Email tidak valid';
        notifyListeners();
        return false;
      }

      // Cek jika email sudah digunakan oleh user lain
      final emailExists = _usersBox.values.any(
        (u) => u.email == updatedUser.email && u.id != updatedUser.id,
      );

      if (emailExists) {
        _error = 'Email sudah digunakan oleh user lain';
        notifyListeners();
        return false;
      }

      await _usersBox.put(updatedUser.id, updatedUser);

      final updateTime = _dateFormatter.format(DateTime.now());
      print('User ${updatedUser.name} diupdate pada: $updateTime');

      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Terjadi kesalahan saat update user: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  // 4. Delete user
  Future<bool> deleteUser(String id) async {
    try {
      final user = _usersBox.get(id);

      if (user != null && user.role == 'owner') {
        _error = 'Tidak dapat menghapus akun owner';
        notifyListeners();
        return false;
      }

      if (_currentUser != null && _currentUser!.id == id) {
        _error = 'Tidak dapat menghapus akun yang sedang login';
        notifyListeners();
        return false;
      }

      await _usersBox.delete(id);

      final deleteTime = _dateFormatter.format(DateTime.now());
      print('User dengan ID $id dihapus pada: $deleteTime');

      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Terjadi kesalahan saat menghapus user: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  // Helper method untuk generate user ID
  String generateUserId(String prefix) {
    final timestamp = DateFormat('yyyyMMddHHmmss').format(DateTime.now());
    return '${prefix}_$timestamp';
  }

  // Email validator sederhana
  bool _validateEmail(String email) {
    final emailRegExp = RegExp(r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+');
    return emailRegExp.hasMatch(email);
  }
}
