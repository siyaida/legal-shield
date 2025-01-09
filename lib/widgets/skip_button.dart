import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';

class SkipButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SkipButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        context.appLocalization.skip,
      ),
    );
  }
}
