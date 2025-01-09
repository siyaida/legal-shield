import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/widgets/custom_svg.dart';
import 'package:legal_shield/widgets/stretch_button.dart';

class AiHomeButton extends StatelessWidget {
  final VoidCallback onPressed;

  const AiHomeButton({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return StretchedButton(
      backgroundColor: context.colorPalette.grey8E8,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      onPressed: onPressed,
      child: Row(
        children: [
          const CustomSvg(MyIcons.messagesMixed),
          const SizedBox(width: 9),
          Text(
            context.appLocalization.doYouHaveALegalQuestion,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: context.colorPalette.secondary,
            ),
          ),
          const Spacer(),
          const CustomSvg(MyIcons.sendMixed),
        ],
      ),
    );
  }
}
