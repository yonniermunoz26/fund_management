part of 'transaction_history.dart';

final transactionHistoryViewModelProvider =
    StateNotifierProvider<TransactionHistoryViewModel, TransactionHistoryState>(
      TransactionHistoryViewModel.new,
    );

class TransactionHistoryViewModel
    extends StateNotifier<TransactionHistoryState> {
  TransactionHistoryViewModel(this.ref)
    : super(TransactionHistoryState.initial);

  final Ref ref;

  void addTransaction(Transaction transaction) {
    state = state.copyWith(transactions: [transaction, ...state.transactions]);
  }
}
