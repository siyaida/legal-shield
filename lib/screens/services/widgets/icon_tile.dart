import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_theme.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

class IconTile extends StatelessWidget {
  final String icon, title;

  const IconTile({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      minTileHeight: 0,
      minVerticalPadding: 0,
      contentPadding: EdgeInsets.zero,
      horizontalTitleGap: 2,
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w400,
        fontSize: 12,
        color: context.colorPalette.white,
        fontFamily: MyTheme.fontFamily,
      ),
      leading: CustomSvg(icon),
      title: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
