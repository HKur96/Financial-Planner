/// Account type for categorizing balances.
enum AccountType { bank, eWallet, cash, other }

/// Represents a single account balance entry (Step 4).
class AccountBalance {
  final String id;
  final String name;
  final String subtitle;
  final double amount;
  final AccountType type;
  final String iconName;

  const AccountBalance({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.amount,
    required this.type,
    required this.iconName,
  });

  AccountBalance copyWith({
    String? id,
    String? name,
    String? subtitle,
    double? amount,
    AccountType? type,
    String? iconName,
  }) {
    return AccountBalance(
      id: id ?? this.id,
      name: name ?? this.name,
      subtitle: subtitle ?? this.subtitle,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      iconName: iconName ?? this.iconName,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'subtitle': subtitle,
        'amount': amount,
        'type': type.index,
        'iconName': iconName,
      };

  factory AccountBalance.fromMap(Map<dynamic, dynamic> map) => AccountBalance(
        id: map['id'] as String,
        name: map['name'] as String,
        subtitle: map['subtitle'] as String,
        amount: (map['amount'] as num).toDouble(),
        type: AccountType.values[map['type'] as int],
        iconName: map['iconName'] as String,
      );
}
