/// Represents a sinking fund goal (Step 2).
class SinkingFund {
  final String id;
  final String name;
  final double targetAmount;
  final double savedAmount;
  final String iconName;

  const SinkingFund({
    required this.id,
    required this.name,
    required this.targetAmount,
    required this.savedAmount,
    required this.iconName,
  });

  double get progress =>
      targetAmount > 0 ? (savedAmount / targetAmount).clamp(0.0, 1.0) : 0.0;

  double get progressPercent => progress * 100;

  SinkingFund copyWith({
    String? id,
    String? name,
    double? targetAmount,
    double? savedAmount,
    String? iconName,
  }) {
    return SinkingFund(
      id: id ?? this.id,
      name: name ?? this.name,
      targetAmount: targetAmount ?? this.targetAmount,
      savedAmount: savedAmount ?? this.savedAmount,
      iconName: iconName ?? this.iconName,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'targetAmount': targetAmount,
        'savedAmount': savedAmount,
        'iconName': iconName,
      };

  factory SinkingFund.fromMap(Map<dynamic, dynamic> map) => SinkingFund(
        id: map['id'] as String,
        name: map['name'] as String,
        targetAmount: (map['targetAmount'] as num).toDouble(),
        savedAmount: (map['savedAmount'] as num).toDouble(),
        iconName: map['iconName'] as String,
      );
}
