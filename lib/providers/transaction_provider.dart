import 'package:flutter/material.dart';

import '../models/transaction_model.dart';
import '../repositories/transaction_repository.dart';

class TransactionProvider extends ChangeNotifier {
  final TransactionRepository repository =
      TransactionRepository();

  List<TransactionModel> transactions = [];

  TransactionProvider() {
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    transactions =
        await repository.getTransactions();

    notifyListeners();
  }

  Future<void> addTransaction(
    TransactionModel transaction,
  ) async {
    await repository.addTransaction(
      transaction,
    );

    await loadTransactions();
  }

  Future<void> deleteTransaction(
    int id,
  ) async {
    await repository.deleteTransaction(
      id,
    );

    await loadTransactions();
  }

  Future<void> updateTransaction(
    TransactionModel transaction,
  ) async {
    await repository.updateTransaction(
      transaction,
    );

    await loadTransactions();
  }

  double get balance {
    double total = 0;

    for (final item in transactions) {
      if (item.type == 'Entrada') {
        total += item.value;
      } else {
        total -= item.value;
      }
    }

    return total;
  }

  double get totalEntradas {
    double total = 0;

    for (final item in transactions) {
      if (item.type == 'Entrada') {
        total += item.value;
      }
    }

    return total;
  }

  double get totalSaidas {
    double total = 0;

    for (final item in transactions) {
      if (item.type == 'Saída') {
        total += item.value;
      }
    }

    return total;
  }
}