import 'package:fund_management/data/entities/funds/fund.dart';

class FundModel extends Fund {
  const FundModel({
    required super.id,
    required super.name,
    required super.minimumAmount,
    required super.category,
  });

  factory FundModel.fromJson(Map<String, dynamic> json) {
    return FundModel(
      id: json['id'] as int,
      name: json['name'] as String,
      minimumAmount: (json['minimumAmount'] as num).toDouble(),
      category: json['category'] as String,
    );
  }
}
