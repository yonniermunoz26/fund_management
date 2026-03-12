part of 'fund_list.dart';

final fundListViewModelProvider =
    StateNotifierProvider<FundListViewModel, FundListState>(
      FundListViewModel.new,
    );

class FundListViewModel extends StateNotifier<FundListState> {
  FundListViewModel(this.ref) : super(FundListState.initial);

  final Ref ref;

  Future<void> getInitialData() async {
    state = state.copyWith(isLoading: true, clearErrorMessage: true);
    final result = await ref.read(getFundsUseCaseProvider).call();
    result.when(
      onSuccess: (List<Fund> funds) {
        state = state.copyWith(funds: funds, isLoading: false);
      },
      onError: (error) {
        state = state.copyWith(isLoading: false, errorMessage: error.message);
      },
    );
  }

  Future<void> onTapSuscriptionButton(int i, BuildContext context) async {
    final fund = state.funds[i];
    final currentUSerBalance = ref.read(dashboardViewModelProvider).userBalance;
    if (fund.isSuscribed) {
      List<Fund> funds = List<Fund>.from(state.funds);
      funds[i] = fund.copyWith(isSuscribed: false);
      state = state.copyWith(funds: funds);
      ref
          .read(dashboardViewModelProvider.notifier)
          .modifyUserBalance(currentUSerBalance + fund.minimumAmount);
      ref
          .read(transactionHistoryViewModelProvider.notifier)
          .addTransaction(
            Transaction(fund: funds[i], notification: '', date: DateTime.now()),
          );
    } else if (currentUSerBalance >= fund.minimumAmount) {
      final result = await showDialog<String>(
        context: context,
        builder: (_) => NotificationSuscriptionChanelForm(),
      );
      if (result == null) return;
      List<Fund> funds = List<Fund>.from(state.funds);
      funds[i] = fund.copyWith(isSuscribed: true);
      state = state.copyWith(funds: funds);
      ref
          .read(dashboardViewModelProvider.notifier)
          .modifyUserBalance(currentUSerBalance - fund.minimumAmount);
      ref
          .read(transactionHistoryViewModelProvider.notifier)
          .addTransaction(
            Transaction(
              fund: funds[i],
              notification: result,
              date: DateTime.now(),
            ),
          );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'You do not have enough amount to subscribe to this fund',
          ),
        ),
      );
    }
  }
}
