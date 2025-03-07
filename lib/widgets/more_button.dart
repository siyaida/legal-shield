import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';

class MoreButton extends StatelessWidget {
  final VoidCallback onPressed;
  final Color? foregroundColor;

  const MoreButton({
    super.key,
    required this.onPressed,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.appLocalization.more,
            style: TextStyle(
              color: foregroundColor,
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            color: foregroundColor ?? context.colorPalette.secondary,
          ),
        ],
      ),
    );
  }
}
