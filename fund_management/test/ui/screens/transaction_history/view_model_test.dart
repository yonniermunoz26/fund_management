import 'package:flutter_test/flutter_test.dart';
import 'package:fund_management/ui/screens/transaction_history/transaction_history.dart';
import 'package:fund_management/data/entities/transactions/transaction.dart';
import 'package:fund_management/data/entities/funds/fund.dart';
import 'package:riverpod/riverpod.dart';

void main() {
  group('TransactionHistoryViewModel', () {
    late ProviderContainer container;

    setUp(() {
      container = ProviderContainer();
    });

    tearDown(() {
      container.dispose();
    });

    test('initial state is empty list', () {
      final state = container.read(transactionHistoryViewModelProvider);
      expect(state.transactions, isEmpty);
    });

    test('addTransaction prepends to list', () {
      final notifier = container.read(transactionHistoryViewModelProvider.notifier);
      final fund = const Fund(id: 1, name: 'Test', minimumAmount: 10, category: 'A');
      final tx = Transaction(fund: fund, notification: 'note', date: DateTime(2020));
      notifier.addTransaction(tx);
      final state = container.read(transactionHistoryViewModelProvider);
      expect(state.transactions, [tx]);

      // add another and verify order
      final tx2 = Transaction(fund: fund, notification: 'note2', date: DateTime(2021));
      notifier.addTransaction(tx2);
      final newState = container.read(transactionHistoryViewModelProvider);
      expect(newState.transactions, [tx2, tx]);
    });
  });
}
