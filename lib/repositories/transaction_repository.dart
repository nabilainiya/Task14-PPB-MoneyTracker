import '../database/database_helper.dart';
import '../models/transaction_model.dart';

class TransactionRepository {
  final DatabaseHelper _databaseHelper =
      DatabaseHelper.instance;

  // CREATE
  Future<int> addTransaction(
    TransactionModel transaction,
  ) async {
    return await _databaseHelper.insertTransaction(
      transaction.toMap(),
    );
  }

  // READ
  Future<List<TransactionModel>> getAllTransactions() async {
    final data = await _databaseHelper.getTransactions();

    return data
        .map((item) => TransactionModel.fromMap(item))
        .toList();
  }

  // UPDATE
  Future<int> updateTransaction(
    TransactionModel transaction,
  ) async {
    if (transaction.id == null) {
      throw ArgumentError(
        'Transaction ID cannot be null when updating.',
      );
    }

    return await _databaseHelper.updateTransaction(
      transaction.id!,
      transaction.toMap(),
    );
  }

  // DELETE
  Future<int> deleteTransaction(int id) async {
    return await _databaseHelper.deleteTransaction(id);
  }

  // CALCULATE TOTAL INCOME
  Future<double> getTotalIncome() async {
    final transactions = await getAllTransactions();

    return transactions
        .where((item) => item.type == 'Income')
      .fold<double>(
        0.0,
        (total, item) => total + item.amount,
      );
  }

  // CALCULATE TOTAL EXPENSE
  Future<double> getTotalExpense() async {
    final transactions = await getAllTransactions();

    return transactions
        .where((item) => item.type == 'Expense')
      .fold<double>(
        0.0,
        (total, item) => total + item.amount,
      );
  }

  // CALCULATE BALANCE
  Future<double> getCurrentBalance() async {
    final income = await getTotalIncome();
    final expense = await getTotalExpense();

    return income - expense;
  }
}
