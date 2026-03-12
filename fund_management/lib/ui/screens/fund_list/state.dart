part of 'fund_list.dart';

class FundListState {
  final List<Fund> funds;
  final bool isLoading;
  final String? errorMessage;

  const FundListState({
    required this.funds,
    required this.isLoading,
    this.errorMessage,
  });

  static const FundListState initial = FundListState(
    funds: [],
    isLoading: false,
  );

  FundListState copyWith({
    List<Fund>? funds,
    bool? isLoading,
    String? errorMessage,
    bool clearErrorMessage = false,
  }) {
    return FundListState(
      funds: funds ?? this.funds,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearErrorMessage
          ? null
          : errorMessage ?? this.errorMessage,
    );
  }
}
