part of 'dashboard.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _currentIndex = 0;

  void onTapTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(dashboardViewModelProvider);
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        actions: [
          CText.dark('User Balance', style: TypoHeading.h1),
          Spacing.spacingH8,
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Icon(Icons.attach_money, color: AppColors.lightText),
                  CText.light(
                    state.userBalance.toStringAsFixed(0),
                    style: TypoHeading.h1,
                  ),
                ],
              ),
            ),
          ),
          Spacing.spacingH32,
        ],
        bottom: TabBar(
          controller: _tabController,
          onTap: onTapTab,
          tabs: [
            Tab(text: 'Funds'),
            Tab(text: 'History'),
          ],
        ),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [FundListScreen(), TransactionHistoryScreen()],
      ),
    );
  }
}
