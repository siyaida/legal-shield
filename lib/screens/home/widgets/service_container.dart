import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

class ServiceContainer extends StatelessWidget {
  final String icon, label;
  final VoidCallback onPressed;

  const ServiceContainer({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 71,
      padding: const EdgeInsets.all(10),
      color: context.colorPalette.grey8E8,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      highlightElevation: 0,
      onPressed: onPressed,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomSvg(icon),
            const SizedBox(
              height: 10,
            ),
            AutoSizeText(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: context.colorPalette.grey030,
              ),
              maxLines: 1,
              minFontSize: 8,
              maxFontSize: 14,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
