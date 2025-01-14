import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_theme.dart';

class StretchedButton extends StatelessWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final EdgeInsetsGeometry? margin;
  final AlignmentGeometry alignment;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final EdgeInsetsGeometry? padding;

  const StretchedButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.margin,
    this.alignment = Alignment.center,
    this.backgroundColor,
    this.padding,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin ?? EdgeInsets.zero,
      child: Align(
        alignment: alignment,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            minimumSize: const Size(600, 48),
            backgroundColor: backgroundColor ?? context.colorPalette.blackC0C,
            foregroundColor: foregroundColor,
            textStyle: const TextStyle(
              fontFamily: MyTheme.fontFamily,
              fontWeight: FontWeight.w800,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(MyTheme.radiusSecondary),
            ),
            // disabledBackgroundColor: context.colorPalette.grey8F8,
            padding: padding,
          ),
          child: child,
        ),
      ),
    );
  }
}
