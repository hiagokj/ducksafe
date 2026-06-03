import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:hive_flutter/hive_flutter.dart';

import '../core/database/database_helper.dart';
import '../models/transaction_model.dart';

class TransactionRepository {
  final _sqliteDb = SqliteDatabase();

  Future<List<TransactionModel>> getTransactions() async {
    if (kIsWeb) {
      // Usar Hive em Web
      final box = await Hive.openBox('transactions');
      final transactions = <TransactionModel>[];
      for (int i = 0; i < box.length; i++) {
        final data = box.getAt(i);
        if (data is Map) {
          transactions.add(TransactionModel.fromMap(
            Map<String, dynamic>.from(data),
          ));
        }
      }
      return transactions.reversed.toList();
    }

    // Usar SQLite em Mobile/Desktop
    final db = await _sqliteDb.getDatabase();
    final result = await db.query('transactions', orderBy: 'id DESC');
    return result.map((item) => TransactionModel.fromMap(item)).toList();
  }

  Future<void> addTransaction(TransactionModel transaction) async {
    if (kIsWeb) {
      final box = await Hive.openBox('transactions');
      await box.add(transaction.toMap());
      return;
    }

    final db = await _sqliteDb.getDatabase();
    await db.insert('transactions', transaction.toMap());
  }

  Future<void> deleteTransaction(int id) async {
    if (kIsWeb) {
      final box = await Hive.openBox('transactions');
      int keyToDelete = -1;
      for (int i = 0; i < box.length; i++) {
        final data = box.getAt(i);
        if (data is Map && data['id'] == id) {
          keyToDelete = i;
          break;
        }
      }
      if (keyToDelete != -1) {
        await box.deleteAt(keyToDelete);
      }
      return;
    }

    final db = await _sqliteDb.getDatabase();
    await db.delete('transactions', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    if (kIsWeb) {
      final box = await Hive.openBox('transactions');
      int keyToUpdate = -1;
      for (int i = 0; i < box.length; i++) {
        final data = box.getAt(i);
        if (data is Map && data['id'] == transaction.id) {
          keyToUpdate = i;
          break;
        }
      }
      if (keyToUpdate != -1) {
        await box.putAt(keyToUpdate, transaction.toMap());
      }
      return;
    }

    final db = await _sqliteDb.getDatabase();
    await db.update('transactions', transaction.toMap(),
        where: 'id = ?', whereArgs: [transaction.id]);
  }
}