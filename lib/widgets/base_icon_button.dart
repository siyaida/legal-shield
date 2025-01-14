import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/utils/my_theme.dart';
import 'package:legal_shield/widgets/custom_svg.dart';
import 'package:legal_shield/widgets/stretch_button.dart';

class BaseIconButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text, icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final FontWeight? fontWeight;

  const BaseIconButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return StretchedButton(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomSvg(icon),
          const SizedBox(width: 10),
          Flexible(
            child: AutoSizeText(
              text,
              minFontSize: 10,
              maxFontSize: 14,
              maxLines: 1,
              style: TextStyle(
                fontFamily: MyTheme.fontFamily,
                fontWeight: fontWeight ?? FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
