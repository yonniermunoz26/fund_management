part of 'transaction_history.dart';

class TransactionHistoryScreen extends ConsumerWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(transactionHistoryViewModelProvider);
    return Visibility(
      visible: state.transactions.isNotEmpty,
      replacement: Center(child: Text('No transactions yet.')),
      child: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final transaction = state.transactions[index];
              return ListTile(
                title: CText.dark(transaction.transactionName),
                subtitle: CText.dark('Amount: ${transaction.formattedAmount}'),
                leading: CircleAvatar(
                  backgroundColor: transaction.fund.isSuscribed
                      ? AppColors.error.soft
                      : AppColors.success.soft,
                  foregroundColor: transaction.fund.isSuscribed
                      ? AppColors.error.strong
                      : AppColors.success.strong,
                  child: Icon(
                    !transaction.fund.isSuscribed
                        ? Icons.keyboard_arrow_right
                        : Icons.keyboard_arrow_left,
                  ),
                ),
              );
            }, childCount: state.transactions.length),
          ),
        ],
      ),
    );
  }
}
