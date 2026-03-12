part of 'dashboard.dart';

final dashboardViewModelProvider =
    StateNotifierProvider<DashboardViewModel, DashboardState>(
      DashboardViewModel.new,
    );

class DashboardViewModel extends StateNotifier<DashboardState> {
  DashboardViewModel(this.ref) : super(DashboardState.initial);

  final Ref ref;

  void modifyUserBalance(double newBalance) {
    state = state.copyWith(userBalance: newBalance);
  }
}
