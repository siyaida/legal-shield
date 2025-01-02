import 'package:flutter/material.dart';

import 'my_theme.dart';

class ColorPalette {
  final BuildContext _context;

  ColorPalette(this._context);

  static of(BuildContext context) => ColorPalette(context);

  bool get _isLightTheme => MyTheme.isLightTheme(_context);

  ///common
  Color get white => Colors.white;
  Color get black => Colors.black;

  Color get primary => const Color(0xFFBC923F);
  Color get secondary => const Color(0xFF303030);

  //grey
  Color get greyECE => const Color(0xFFECECEC);
  Color get grey9D9 => const Color(0xFFD9D9D9);
}
