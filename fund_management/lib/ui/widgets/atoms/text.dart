import 'package:flutter/material.dart';
import 'package:fund_management/ui/ions/app_colors.dart';

class CText extends StatelessWidget {
  const CText.light(this.data, {this.style, this.textAlign, super.key})
    : textColor = AppColors.lightText;

  const CText.dark(this.data, {this.style, this.textAlign, super.key})
    : textColor = AppColors.darkText;

  final String data;
  final TextStyle? style;
  final Color textColor;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      data,
      style: (style ?? TextStyle()).copyWith(color: textColor),
      textAlign: textAlign,
    );
  }
}
