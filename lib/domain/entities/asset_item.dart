/// Represents a single savings or investment asset (Step 1).
class AssetItem {
  final String id;
  final String name;
  final double amount;

  const AssetItem({
    required this.id,
    required this.name,
    required this.amount,
  });

  AssetItem copyWith({String? id, String? name, double? amount}) {
    return AssetItem(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'amount': amount,
      };

  factory AssetItem.fromMap(Map<dynamic, dynamic> map) => AssetItem(
        id: map['id'] as String,
        name: map['name'] as String,
        amount: (map['amount'] as num).toDouble(),
      );

  @override
  String toString() => 'AssetItem(id: $id, name: $name, amount: $amount)';
}
