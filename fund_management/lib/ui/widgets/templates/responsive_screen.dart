import 'package:flutter/material.dart';
import 'package:fund_management/ui/utils/responsive.dart';

class ResponsiveScreenTemplate extends StatelessWidget {
  const ResponsiveScreenTemplate({
    required this.webVersion,
    required this.mobileVersion,
    super.key,
  });

  final Widget webVersion;
  final Widget mobileVersion;

  @override
  Widget build(BuildContext context) {
    return Responsive.of(context).isWeb ? webVersion : mobileVersion;
  }
}
