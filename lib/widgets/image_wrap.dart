import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';

import '../utils/my_images.dart';

class ImageWrap extends StatelessWidget {
  final String? image;
  final AlignmentGeometry? alignment;
  final bool hide;
  final Widget child;

  const ImageWrap({
    super.key,
    required this.image,
    this.alignment,
    required this.child,
    this.hide = false,
  });

  @override
  Widget build(BuildContext context) {
    if (hide) {
      return child;
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colorScheme.surface,
        image: DecorationImage(
          image: AssetImage(image ?? MyImages.kaabaBackground),
          alignment: image != null ? Alignment.center : alignment ?? Alignment.center,
          fit: image != null ? BoxFit.cover : BoxFit.contain,
          colorFilter: image != null
              ? ColorFilter.mode(
                  Colors.black.withValues(alpha: 0.75),
                  BlendMode.darken,
                )
              : null,
        ),
      ),
      child: child,
    );
  }
}
