// lib/models/user_model.dart
import 'package:hive/hive.dart';

class User {
  final String id;
  final String name;
  final String email; // Ganti username dengan email
  final String password;
  final String role; // 'owner' atau 'kasir'

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });

  // Convert User to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'password': password,
      'role': role,
    };
  }

  // Create User from Map
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      password: map['password'],
      role: map['role'],
    );
  }
}

// lib/models/user_model.dart (tambahkan di bagian bawah)
class UserAdapter extends TypeAdapter<User> {
  @override
  final int typeId = 0;

  @override
  User read(BinaryReader reader) {
    return User(
      id: reader.read(),
      name: reader.read(),
      email: reader.read(),
      password: reader.read(),
      role: reader.read(),
    );
  }

  @override
  void write(BinaryWriter writer, User obj) {
    writer.write(obj.id);
    writer.write(obj.name);
    writer.write(obj.email);
    writer.write(obj.password);
    writer.write(obj.role);
  }
}