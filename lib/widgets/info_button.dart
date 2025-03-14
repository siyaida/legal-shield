import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_theme.dart';
import 'package:legal_shield/widgets/custom_svg.dart';
import 'package:legal_shield/widgets/stretch_button.dart';

class InfoButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text, icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? iconColor;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;

  const InfoButton({
    super.key,
    required this.onPressed,
    required this.text,
    required this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.fontWeight,
    this.textAlign,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return StretchedButton(
      backgroundColor: backgroundColor ?? context.colorPalette.grey8E8,
      foregroundColor: foregroundColor ?? context.colorPalette.black030,
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CustomSvg(
            icon,
            color: iconColor,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: AutoSizeText(
              text,
              minFontSize: 10,
              maxFontSize: 14,
              maxLines: 1,
              style: TextStyle(
                fontFamily: MyTheme.fontFamily,
                fontWeight: fontWeight ?? FontWeight.w600,
              ),
              textAlign: textAlign,
            ),
          ),
        ],
      ),
    );
  }
}
