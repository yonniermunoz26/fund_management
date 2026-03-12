import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fund_management/ui/screens/fund_list/fund_list.dart';
import 'package:fund_management/data/entities/funds/fund.dart';
import 'package:fund_management/domain/use_case/get_funds.dart';
import 'package:fund_management/domain/providers/provider.dart';
import 'package:fund_management/ui/screens/dashboard/dashboard.dart';
import 'package:fund_management/ui/screens/transaction_history/transaction_history.dart';
import 'package:fund_management/data/results/result.dart';
import 'package:riverpod/riverpod.dart';

/// Simple fake implementation used to control the returned result.
class FakeGetFundsUseCase implements GetFundsUseCase {
  final FutureResultList<Fund> Function() handler;
  FakeGetFundsUseCase(this.handler);

  @override
  FutureResultList<Fund> call() => handler();
}

void main() {
  group('FundListViewModel', () {
    late ProviderContainer container;
    late FakeGetFundsUseCase fakeUseCase;

    setUp(() {
      // default behavior will be overridden in each test
      fakeUseCase = FakeGetFundsUseCase(() async => Success([],),);
      container = ProviderContainer(overrides: [
        getFundsUseCaseProvider.overrideWithValue(fakeUseCase),
      ]);
    });

    tearDown(() {
      container.dispose();
    });

    test('getInitialData success updates state', () async {
      final sample = const Fund(id: 1, name: 'A', minimumAmount: 10, category: 'X');
      fakeUseCase = FakeGetFundsUseCase(() async => Success<List<Fund>, BackError>([sample]));
      container.updateOverrides([getFundsUseCaseProvider.overrideWithValue(fakeUseCase)]);

      final notifier = container.read(fundListViewModelProvider.notifier);
      await notifier.getInitialData();

      final state = container.read(fundListViewModelProvider);
      expect(state.isLoading, isFalse);
      expect(state.funds, [sample]);
      expect(state.errorMessage, isNull);
    });

    test('getInitialData error updates state with message', () async {
      final error = BackError(message: 'oops', code: 1);
      fakeUseCase = FakeGetFundsUseCase(() async => Error<List<Fund>, BackError>(error));
      container.updateOverrides([getFundsUseCaseProvider.overrideWithValue(fakeUseCase)]);

      final notifier = container.read(fundListViewModelProvider.notifier);
      await notifier.getInitialData();

      final state = container.read(fundListViewModelProvider);
      expect(state.isLoading, isFalse);
      expect(state.funds, isEmpty);
      expect(state.errorMessage, 'oops');
    });

    test('onTapSuscriptionButton unsubscribes and updates other providers', () async {
      // prepare container with states for dashboard and transaction history
      // container already set up in setUp; we can modify state directly

      // initial data: one subscribed fund
      final fund = const Fund(
          id: 1, name: 'A', minimumAmount: 100, category: 'X', isSuscribed: true);
      container.read(fundListViewModelProvider.notifier).state =
          FundListState(funds: [fund], isLoading: false);
      // set dashboard state to userBalance 200
      container.read(dashboardViewModelProvider.notifier).modifyUserBalance(200);

      // create a fake BuildContext since branch won't use it
      final context = _FakeBuildContext();
      await container
          .read(fundListViewModelProvider.notifier)
          .onTapSuscriptionButton(0, context);

      final newFund = container.read(fundListViewModelProvider).funds.first;
      expect(newFund.isSuscribed, isFalse);

      final newBalance = container.read(dashboardViewModelProvider).userBalance;
      expect(newBalance, 300); // increased by minimumAmount

      final txs = container.read(transactionHistoryViewModelProvider).transactions;
      expect(txs, isNotEmpty);
      expect(txs.first.fund.isSuscribed, isFalse);
    });
  });
}

/// Fake BuildContext that does nothing; used for methods which don't call context APIs
class _FakeBuildContext extends Fake implements BuildContext {}
