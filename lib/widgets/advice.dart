import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';

import '../utils/dimensions.dart';

class Advice extends StatelessWidget {
  final String text;
  final Color? color;

  const Advice({
    super.key,
    required this.text,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: kScreenMargin, vertical: kScreenMargin),
      child: ListBody(
        children: [
          Text(
            context.appLocalization.legalAdvice,
            style: TextStyle(
              fontSize: 16,
              color: context.colorPalette.primary,
            ),
          ),
          Text(
            text,
            style: DefaultTextStyle.of(context).style.copyWith(
                  color: color,
                ),
          ),
        ],
      ),
    );
  }
}
