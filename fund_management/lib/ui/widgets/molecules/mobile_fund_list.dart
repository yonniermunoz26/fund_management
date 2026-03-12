import 'package:flutter/material.dart';
import 'package:fund_management/data/entities/funds/fund.dart';
import 'package:fund_management/ui/ions/app_colors.dart';
import 'package:fund_management/ui/ions/typos.dart';
import 'package:fund_management/ui/widgets/atoms/filled_button.dart';
import 'package:fund_management/ui/widgets/atoms/text.dart';

class MobileFundList extends StatelessWidget {
  const MobileFundList({
    required this.funds,
    this.onTapSuscriptionButton,
    super.key,
  });

  final List<Fund> funds;
  final void Function(int)? onTapSuscriptionButton;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate((context, i) {
        return Card(
          color: AppColors.cardBackground,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CText.dark(funds[i].name, style: TypoHeading.h2),
                const SizedBox(height: 8),
                CText.dark(
                  'Amount: \$${funds[i].minimumAmount.toStringAsFixed(0)}',
                ),
                const SizedBox(height: 4),
                CText.dark('Category: ${funds[i].category}'),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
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
              ],
            ),
          ),
        );
      }, childCount: funds.length),
    );
  }
}
