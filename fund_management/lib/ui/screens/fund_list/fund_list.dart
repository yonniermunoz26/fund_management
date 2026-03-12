library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fund_management/data/entities/funds/fund.dart';
import 'package:fund_management/data/entities/transactions/transaction.dart';
import 'package:fund_management/domain/providers/provider.dart'
    show getFundsUseCaseProvider;
import 'package:fund_management/ui/ions/app_colors.dart';
import 'package:fund_management/ui/ions/typos.dart';
import 'package:fund_management/ui/screens/dashboard/dashboard.dart'
    show dashboardViewModelProvider;
import 'package:fund_management/ui/screens/transaction_history/transaction_history.dart'
    show transactionHistoryViewModelProvider;
import 'package:fund_management/ui/widgets/atoms/filled_button.dart';
import 'package:fund_management/ui/widgets/atoms/spacing.dart';
import 'package:fund_management/ui/widgets/atoms/text.dart';
import 'package:fund_management/ui/widgets/organisms/fund_list.dart';
import 'package:riverpod/legacy.dart';

part 'state.dart';
part 'ui.dart';
part 'view_model.dart';
