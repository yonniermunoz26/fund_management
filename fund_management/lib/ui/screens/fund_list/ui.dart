part of 'fund_list.dart';

class FundListScreen extends ConsumerStatefulWidget {
  const FundListScreen({super.key});

  @override
  ConsumerState<FundListScreen> createState() => _FundListScreenState();
}

class _FundListScreenState extends ConsumerState<FundListScreen> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(fundListViewModelProvider.notifier).getInitialData();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(fundListViewModelProvider);
    final viewModel = ref.read(fundListViewModelProvider.notifier);
    return Visibility(
      visible: state.isLoading,
      replacement: Visibility(
        visible: state.errorMessage == null,
        replacement: Center(
          child: Text(state.errorMessage ?? 'An error occurred'),
        ),
        child: CustomScrollView(
          slivers: [
            FundList(
              funds: state.funds,
              onTapSuscriptionButton: (int i) =>
                  viewModel.onTapSuscriptionButton(i, context),
            ),
          ],
        ),
      ),
      child: const Center(child: CircularProgressIndicator()),
    );
  }
}
