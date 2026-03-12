part of 'dashboard.dart';

class DashboardState {
  final double userBalance;

  const DashboardState({required this.userBalance});

  static const DashboardState initial = DashboardState(userBalance: 500000);

  DashboardState copyWith({double? userBalance}) {
    return DashboardState(userBalance: userBalance ?? this.userBalance);
  }
}
