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

class NotificationSuscriptionChanelForm extends StatefulWidget {
  const NotificationSuscriptionChanelForm({super.key});

  @override
  State<NotificationSuscriptionChanelForm> createState() =>
      _NotificationSuscriptionChanelFormState();
}

class _NotificationSuscriptionChanelFormState
    extends State<NotificationSuscriptionChanelForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 400),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CText.dark(
                      'Subscribe to Fund',
                      style: TypoHeading.h2,
                      textAlign: TextAlign.center,
                    ),
                    Spacing.spacingV12,
                    CText.dark(
                      'Please, type your phone number or email for send you notifications about this fund',
                      style: TypoBody.body1,
                      textAlign: TextAlign.center,
                    ),
                    Spacing.spacingV12,
                    TextFormField(
                      validator: Validator.validateEmailOrPhone,
                      controller: _controller,
                      decoration: InputDecoration(
                        labelText: 'Notification Channel',
                      ),
                    ),
                    Spacing.spacingV12,
                    Row(
                      children: [
                        Expanded(
                          child: CFilledButton(
                            backgroundColor: AppColors.primary,
                            surfaceColor: AppColors.cardBackground,
                            onPressed: () {
                              final validate = _formKey.currentState
                                  ?.validate();
                              if (validate ?? false) {
                                Navigator.of(context).pop(_controller.text);
                              }
                            },
                            text: 'Confirm',
                          ),
                        ),
                        Spacing.spacingH12,
                        Expanded(
                          child: CFilledButton(
                            backgroundColor: AppColors.cardBackground,
                            surfaceColor: AppColors.primary,
                            onPressed: () => Navigator.of(context).pop(),
                            text: 'Cancel',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class Validator {
  const Validator._();

  static bool isEmail(String value) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(value);
  }

  static bool isPhoneNumber(String value) {
    final phoneRegex = RegExp(r'^\+?[0-9]{7,15}$');
    return phoneRegex.hasMatch(value);
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    } else if (!isEmail(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    } else if (!isPhoneNumber(value)) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  static String? validateEmailOrPhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    } else if (!isEmail(value) && !isPhoneNumber(value)) {
      return 'Please enter a valid email or phone number';
    }
    return null;
  }
}
