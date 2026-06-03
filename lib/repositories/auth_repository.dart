import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:hive_flutter/hive_flutter.dart';

import '../core/database/database_helper.dart';
import '../models/user_model.dart';

class AuthRepository {
  final _sqliteDb = SqliteDatabase();

  Future<void> register(UserModel user) async {
    if (kIsWeb) {
      final box = await Hive.openBox('users');
      await box.add(user.toMap());
      return;
    }

    final db = await _sqliteDb.getDatabase();
    await db.insert('users', user.toMap());
  }

  Future<UserModel?> login(String email, String password) async {
    if (kIsWeb) {
      final box = await Hive.openBox('users');
      for (int i = 0; i < box.length; i++) {
        final data = box.getAt(i);
        if (data is Map) {
          final user = UserModel.fromMap(Map<String, dynamic>.from(data));
          if (user.email == email.trim() && user.password == password.trim()) {
            return user;
          }
        }
      }
      return null;
    }

    final db = await _sqliteDb.getDatabase();
    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email.trim(), password.trim()],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return UserModel.fromMap(result.first);
  }

  Future<UserModel?> getUserByEmail(String email) async {
    if (kIsWeb) {
      final box = await Hive.openBox('users');
      for (int i = 0; i < box.length; i++) {
        final data = box.getAt(i);
        if (data is Map) {
          final user = UserModel.fromMap(Map<String, dynamic>.from(data));
          if (user.email == email.trim()) {
            return user;
          }
        }
      }
      return null;
    }

    final db = await _sqliteDb.getDatabase();
    final result = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email.trim()],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return UserModel.fromMap(result.first);
  }
}