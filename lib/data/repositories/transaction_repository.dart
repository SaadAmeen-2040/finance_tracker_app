import '../datasources/local/database_helper.dart';
import '../models/transaction_model.dart';

class TransactionRepository {
  final DatabaseHelper databaseHelper;

  TransactionRepository({required this.databaseHelper});

  Future<int> addTransaction(TransactionModel transaction) {
    return databaseHelper.insertTransaction(transaction);
  }

  Future<List<TransactionModel>> getAllTransactions() {
    return databaseHelper.getAllTransactions();
  }

  Future<TransactionModel?> getTransactionById(String id) {
    return databaseHelper.getTransactionById(id);
  }

  Future<List<TransactionModel>> getFilteredTransactions({
    String? searchQuery,
    String? type,
    String? category,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return databaseHelper.getFilteredTransactions(
      searchQuery: searchQuery,
      type: type,
      category: category,
      startDate: startDate,
      endDate: endDate,
    );
  }

  Future<int> updateTransaction(TransactionModel transaction) {
    return databaseHelper.updateTransaction(transaction);
  }

  Future<int> deleteTransaction(String id) {
    return databaseHelper.deleteTransaction(id);
  }

  Future<int> clearAllTransactions() {
    return databaseHelper.clearAllTransactions();
  }
}
