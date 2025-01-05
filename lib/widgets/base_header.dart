import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';

class BaseHeader extends StatelessWidget {
  final Widget? leading;
  final Widget? title;
  final Widget? trailing;
  final EdgeInsetsGeometry contentPadding;

  const BaseHeader({
    super.key,
    this.leading,
    this.trailing,
    this.title,
    this.contentPadding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: leading,
      title: title,
      titleTextStyle: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w800,
        color: context.colorPalette.primary,
      ),
      minVerticalPadding: 0,
      minTileHeight: 10,
      contentPadding: contentPadding,
      horizontalTitleGap: leading == null ? 0 : 5,
      trailing: trailing,
    );
  }
}
