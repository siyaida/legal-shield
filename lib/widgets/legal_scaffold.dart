import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_images.dart';

import 'base_back_button.dart';

class LegalScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final AlignmentGeometry alignment;
  final String? image;

  const LegalScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.alignment = Alignment.bottomCenter,
    this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        actionIconTheme: ActionIconThemeData(
          backButtonIconBuilder: (BuildContext context) {
            return BaseBackButton(
              color: image != null ? context.colorPalette.white : null,
            );
          },
        ),
        appBarTheme: Theme.of(context).appBarTheme.copyWith(
              foregroundColor: image != null ? context.colorPalette.white : null,
            ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.colorScheme.surface,
          image: DecorationImage(
            image: AssetImage(image ?? MyImages.kaabaBackground),
            alignment: image != null ? Alignment.center : alignment,
            fit: image != null ? BoxFit.cover : BoxFit.contain,
            colorFilter: image != null
                ? ColorFilter.mode(
                    Colors.black.withOpacity(0.75),
                    BlendMode.darken,
                  )
                : null,
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: appBar,
          floatingActionButtonLocation: floatingActionButtonLocation,
          floatingActionButton: floatingActionButton,
          bottomNavigationBar: bottomNavigationBar,
          body: body,
        ),
      ),
    );
  }
}
