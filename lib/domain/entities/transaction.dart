/// Transaction category
enum TransactionCategory {
  food,
  transport,
  shopping,
  utilities,
  entertainment,
  salary,
  investment,
  other,
}

/// Represents a single financial transaction.
class Transaction {
  final String id;
  final String description;
  final double amount;
  final TransactionCategory category;
  final DateTime date;
  final bool isIncome;

  const Transaction({
    required this.id,
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
    required this.isIncome,
  });

  String get iconName {
    switch (category) {
      case TransactionCategory.food:
        return 'restaurant';
      case TransactionCategory.transport:
        return 'directions_car';
      case TransactionCategory.shopping:
        return 'shopping_bag';
      case TransactionCategory.utilities:
        return 'electric_bolt';
      case TransactionCategory.entertainment:
        return 'movie';
      case TransactionCategory.salary:
        return 'payments';
      case TransactionCategory.investment:
        return 'trending_up';
      case TransactionCategory.other:
        return 'receipt';
    }
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'description': description,
        'amount': amount,
        'category': category.index,
        'date': date.toIso8601String(),
        'isIncome': isIncome,
      };

  factory Transaction.fromMap(Map<dynamic, dynamic> map) => Transaction(
        id: map['id'] as String,
        description: map['description'] as String,
        amount: (map['amount'] as num).toDouble(),
        category: TransactionCategory.values[map['category'] as int],
        date: DateTime.parse(map['date'] as String),
        isIncome: map['isIncome'] as bool,
      );
}
