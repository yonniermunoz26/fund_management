import 'package:flutter_test/flutter_test.dart';
import 'package:fund_management/ui/screens/dashboard/dashboard.dart';
import 'package:riverpod/riverpod.dart';

void main() {
  group('DashboardViewModel', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('initial state has default balance', () {
      final state = container.read(dashboardViewModelProvider);
      expect(state, DashboardState.initial);
    });

    test('modifyUserBalance updates the state', () {
      final notifier = container.read(dashboardViewModelProvider.notifier);
      notifier.modifyUserBalance(1234.5);
      final newState = container.read(dashboardViewModelProvider);
      expect(newState.userBalance, 1234.5);
    });
  });
}
