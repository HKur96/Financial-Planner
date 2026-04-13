/// Represents a long-term financial goal (Step 3).
class FinancialGoal {
  final String id;
  final String name;
  final String subtitle;
  final double targetAmount;
  final double savedAmount;
  final String iconName;
  final String iconBgColor;

  const FinancialGoal({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.targetAmount,
    required this.savedAmount,
    required this.iconName,
    required this.iconBgColor,
  });

  double get progress =>
      targetAmount > 0 ? (savedAmount / targetAmount).clamp(0.0, 1.0) : 0.0;

  FinancialGoal copyWith({
    String? id,
    String? name,
    String? subtitle,
    double? targetAmount,
    double? savedAmount,
    String? iconName,
    String? iconBgColor,
  }) {
    return FinancialGoal(
      id: id ?? this.id,
      name: name ?? this.name,
      subtitle: subtitle ?? this.subtitle,
      targetAmount: targetAmount ?? this.targetAmount,
      savedAmount: savedAmount ?? this.savedAmount,
      iconName: iconName ?? this.iconName,
      iconBgColor: iconBgColor ?? this.iconBgColor,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'subtitle': subtitle,
        'targetAmount': targetAmount,
        'savedAmount': savedAmount,
        'iconName': iconName,
        'iconBgColor': iconBgColor,
      };

  factory FinancialGoal.fromMap(Map<dynamic, dynamic> map) => FinancialGoal(
        id: map['id'] as String,
        name: map['name'] as String,
        subtitle: map['subtitle'] as String,
        targetAmount: (map['targetAmount'] as num).toDouble(),
        savedAmount: (map['savedAmount'] as num).toDouble(),
        iconName: map['iconName'] as String,
        iconBgColor: map['iconBgColor'] as String,
      );
}
