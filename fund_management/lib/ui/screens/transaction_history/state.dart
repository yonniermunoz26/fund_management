part of 'transaction_history.dart';

class TransactionHistoryState {
  final List<Transaction> transactions;

  const TransactionHistoryState({required this.transactions});

  static const TransactionHistoryState initial = TransactionHistoryState(
    transactions: [],
  );

  TransactionHistoryState copyWith({List<Transaction>? transactions}) {
    return TransactionHistoryState(
      transactions: transactions ?? this.transactions,
    );
  }
}
