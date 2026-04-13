import '../entities/transaction.dart';

/// Abstract contract for transaction operations.
abstract class TransactionRepository {
  Future<List<Transaction>> getTransactions({int? month, int? year});
  Future<void> addTransaction(Transaction transaction);
  Future<void> deleteTransaction(String id);
}
