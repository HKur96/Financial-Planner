import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/local_datasource.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final LocalDataSource _dataSource;

  const TransactionRepositoryImpl(this._dataSource);

  @override
  Future<List<Transaction>> getTransactions({int? month, int? year}) async =>
      _dataSource.getTransactions(month: month, year: year);

  @override
  Future<void> addTransaction(Transaction transaction) =>
      _dataSource.addTransaction(transaction);

  @override
  Future<void> deleteTransaction(String id) =>
      _dataSource.deleteTransaction(id);
}
