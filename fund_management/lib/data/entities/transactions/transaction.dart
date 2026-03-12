import 'package:fund_management/data/entities/funds/fund.dart';

class Transaction {
  final Fund fund;
  final String notification;
  final DateTime date;

  Transaction({
    required this.fund,
    required this.notification,
    required this.date,
  });

  String get formattedAmount =>
      '${fund.isSuscribed ? '-' : '+'}\$${fund.minimumAmount.toStringAsFixed(2)}';

  String get transactionName {
    String action = fund.isSuscribed ? 'Subscription to' : 'Unsubscription to';
    return '$action ${fund.name}';
  }
}
