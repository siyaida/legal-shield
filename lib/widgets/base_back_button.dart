import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';

class BaseBackButton extends StatelessWidget {
  final Color color;

  const BaseBackButton({
    super.key,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.arrow_back_ios,
          size: 20,
          // color: color,
        ),
        Text(
          context.appLocalization.back,
          style: TextStyle(
            // color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
