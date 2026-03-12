import 'package:flutter/material.dart';
import 'package:fund_management/data/entities/funds/fund.dart';
import 'package:fund_management/ui/widgets/molecules/mobile_fund_list.dart';
import 'package:fund_management/ui/widgets/molecules/web_fund_list.dart';
import 'package:fund_management/ui/widgets/templates/responsive_screen.dart';

class FundList extends StatelessWidget {
  const FundList({required this.funds, this.onTapSuscriptionButton, super.key});

  final List<Fund> funds;
  final void Function(int)? onTapSuscriptionButton;

  @override
  Widget build(BuildContext context) {
    return ResponsiveScreenTemplate(
      webVersion: WebFundList(
        funds: funds,
        onTapSuscriptionButton: onTapSuscriptionButton,
      ),
      mobileVersion: MobileFundList(
        funds: funds,
        onTapSuscriptionButton: onTapSuscriptionButton,
      ),
    );
  }
}
