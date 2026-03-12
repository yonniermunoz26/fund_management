import 'package:flutter/material.dart';
import 'package:fund_management/data/entities/funds/fund.dart';
import 'package:fund_management/ui/ions/app_colors.dart';
import 'package:fund_management/ui/ions/typos.dart';
import 'package:fund_management/ui/widgets/atoms/filled_button.dart';
import 'package:fund_management/ui/widgets/atoms/text.dart';

class WebFundList extends StatelessWidget {
  const WebFundList({
    required this.funds,
    this.onTapSuscriptionButton,
    super.key,
  });

  final List<Fund> funds;
  final void Function(int)? onTapSuscriptionButton;

  Widget _headerCell(String text) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: CText.light(text, style: TypoHeading.h1),
      ),
    );
  }

  Widget _dataCell(String text) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: CText.dark(text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      sliver: SliverToBoxAdapter(
        child: Table(
          children: [
            TableRow(
              decoration: BoxDecoration(color: AppColors.primary),
              children: [
                _headerCell('Fund Name'),
                _headerCell('Amount'),
                _headerCell('Category'),
                _headerCell('Subscribed'),
              ],
            ),
            for (int i = 0; i < funds.length; i++)
              TableRow(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(10),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                  color: i % 2 == 1
                      ? AppColors.cardBackground
                      : AppColors.backgroundColor,
                ),
                children: [
                  _dataCell(funds[i].name),
                  _dataCell('\$${funds[i].minimumAmount.toStringAsFixed(0)}'),
                  _dataCell(funds[i].category),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: CFilledButton(
                        surfaceColor: funds[i].isSuscribed
                            ? AppColors.cardBackground
                            : AppColors.primary,
                        backgroundColor: funds[i].isSuscribed
                            ? AppColors.primary
                            : AppColors.secondary,
                        onPressed: () => onTapSuscriptionButton?.call(i),
                        leading: Icon(
                          funds[i].isSuscribed ? Icons.check : Icons.add,
                          color: funds[i].isSuscribed
                              ? AppColors.cardBackground
                              : AppColors.primary,
                        ),
                        text: funds[i].isSuscribed ? 'Subscribed' : 'Subscribe',
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
