class Fund {
  final int id;
  final String name;
  final double minimumAmount;
  final String category;
  final bool isSuscribed;

  const Fund({
    required this.id,
    required this.name,
    required this.minimumAmount,
    required this.category,
    this.isSuscribed = false,
  });

  Fund copyWith({
    int? id,
    String? name,
    double? minimumAmount,
    String? category,
    bool? isSuscribed,
  }) {
    return Fund(
      id: id ?? this.id,
      name: name ?? this.name,
      minimumAmount: minimumAmount ?? this.minimumAmount,
      category: category ?? this.category,
      isSuscribed: isSuscribed ?? this.isSuscribed,
    );
  }
}
