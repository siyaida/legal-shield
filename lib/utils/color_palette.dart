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

  //black
  Color get blackC0C => const Color(0xFF0C0C0C);
  Color get black030 => const Color(0xFF303030);

  //grey
  Color get greyECE => const Color(0xFFECECEC);
  Color get grey9D9 => const Color(0xFFD9D9D9);
  Color get grey7E7 => const Color(0xFFE7E7E7);
  Color get greyE6E => const Color(0xFF6E6E6E);
  Color get grey8E8 => const Color(0xFFE8E8E8);
  Color get grey030 => const Color(0xFF303030);
  Color get greyADA => const Color(0xFFDADADA);
  Color get gold6EE => const Color(0xFFF9F6EE);
  Color get gold2F2 => const Color(0xFFF2F2F2);

  //Green
  Color get green1B4 => const Color(0xFFAEE1B4);
  Color get green773 => const Color(0xFF6CA773);
  Color get green919 => const Color(0xFF07A919);
}
