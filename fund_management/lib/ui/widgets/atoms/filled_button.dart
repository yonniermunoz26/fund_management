import 'package:flutter/material.dart';
import 'package:fund_management/ui/ions/typos.dart';

class CFilledButton extends StatelessWidget {
  const CFilledButton({
    required this.text,
    this.onPressed,
    this.leading,
    this.backgroundColor,
    this.surfaceColor,
    super.key,
  });

  final String text;
  final VoidCallback? onPressed;
  final Widget? leading;
  final Color? backgroundColor;
  final Color? surfaceColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 4)],
          Text(text, style: TypoBody.body2.copyWith(color: surfaceColor)),
        ],
      ),
    );
  }
}
