import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart'; // TAMBAH IMPORT INI
import '../models/auth_model.dart';
import 'usermanage_provider.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  String? _name;
  bool _isLoading = false;
  String? _error;

  User? get user => _user;
  String? get name => _name;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Box untuk menyimpan data user
  late Box<User> _usersBox;

  // RegExp untuk validasi email
  static final RegExp emailRegExp = RegExp(
    r'^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+',
  );

  // RegExp untuk validasi password
  static final RegExp passwordRegExp = RegExp(
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9]).{8,}$',
  );

  final userManage = UserManageProvider();

  // Inisialisasi Hive
  Future<void> init() async {
    _usersBox = await Hive.openBox<User>('users');

    // Buat user owner default jika belum ada
    if (_usersBox.isEmpty) {
      final defaultOwner = User(
        id: userManage.generateUserId('owner'),
        name: 'Bagas Djunaedi',
        email: 'bagas.dj89@gmail.com',
        password: 'Bagas321',
        role: 'owner',
      );
      await _usersBox.put(defaultOwner.id, defaultOwner);
    }
  }

  // ============ METHOD AUTH LOGIN & SIGN UP ============
  // Validasi email
  String? validateEmail(String? email) {
    if (email == null || email.isEmpty) {
      return 'Email tidak boleh kosong';
    }
    if (!emailRegExp.hasMatch(email)) {
      return 'Masukkan email yang valid';
    }
    return null;
  }

  // Validasi password
  String? validatePassword(String? password) {
    if (password == null || password.isEmpty) {
      return 'Password tidak boleh kosong';
    }
    if (!passwordRegExp.hasMatch(password)) {
      return 'Password minimal 8 karakter, mengandung huruf besar, kecil, dan angka';
    }
    return null;
  }

  // Login dengan validasi
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Validasi input
      final emailError = validateEmail(email);
      final passwordError = validatePassword(password);

      if (emailError != null || passwordError != null) {
        _error = emailError ?? passwordError;
        _isLoading = false;
        notifyListeners();
        return false;
      }

      await Future.delayed(const Duration(seconds: 1));

      final user = _usersBox.values.firstWhere(
        (u) => u.email == email && u.password == password,
        orElse: () => User(id: '', name: '', email: '', password: '', role: ''),
      );

      if (user.id.isNotEmpty) {
        _user = user;
        _name = user.name;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = 'Email atau password salah';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = 'Terjadi kesalahan: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout
  void logout() {
    print('Logout dipanggil');
    _user = null;
    _name = null;
    _error = null;
    _isLoading = false;
    print('User setelah logout: $_user');
    notifyListeners();
  }

  // Signup
  Future<bool> signup(
    String name,
    String email,
    String password,
    String role,
  ) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Validasi input
      final emailError = validateEmail(email);
      final passwordError = validatePassword(password);

      if (emailError != null || passwordError != null) {
        _error = emailError ?? passwordError;
        _isLoading = false;
        notifyListeners();
        return false;
      }

      await Future.delayed(const Duration(seconds: 1));

      // Cek apakah email sudah ada
      final userExists = _usersBox.values.any((u) => u.email == email);
      if (userExists) {
        _error = 'Email sudah digunakan';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Buat user baru dengan ID yang lebih rapi
      final newUser = User(
        id: userManage.generateUserId(role),
        name: name,
        email: email,
        password: password,
        role: role,
      );

      await _usersBox.put(newUser.id, newUser);

      // Log timestamp signup
      final signupTime = DateFormat(
        'yyyy-MM-dd HH:mm:ss',
      ).format(DateTime.now());
      print('User baru dibuat: ${newUser.name} pada: $signupTime');

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Terjadi kesalahan: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Verifikasi password owner untuk akses signup
  Future<bool> verifyOwnerPassword(String password) async {
    try {
      // Cari user owner
      final owner = _usersBox.values.firstWhere(
        (u) => u.role == 'owner',
        orElse: () => User(id: '', name: '', email: '', password: '', role: ''),
      );

      if (owner.id.isNotEmpty && owner.password == password) {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Method untuk mendapatkan default owner password
  String getDefaultOwnerPassword() {
    try {
      final owner = _usersBox.values.firstWhere((u) => u.role == 'owner');
      return owner.password;
    } catch (e) {
      return 'Bagas321';
    }
  }

  // Clear error message
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Dispose
  @override
  void dispose() {
    _usersBox.close();
    super.dispose();
  }
}
