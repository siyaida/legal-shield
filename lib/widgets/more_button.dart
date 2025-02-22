import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';

class MoreButton extends StatelessWidget {
  final VoidCallback onPressed;

  const MoreButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(context.appLocalization.more),
          Icon(
            Icons.arrow_forward_ios,
            color: context.colorPalette.secondary,
          ),
        ],
      ),
    );
  }
}
