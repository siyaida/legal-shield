import 'package:flutter/material.dart';
import 'package:legal_shield/screens/subscription/subscription_screen.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/providers_extension.dart';

import '../../../utils/my_icons.dart';
import '../../../widgets/info_button.dart';

class SubscriptionButton extends StatelessWidget {
  final String? icon;
  final String? label;

  const SubscriptionButton({
    super.key,
    this.icon,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    return InfoButton(
      onPressed: () {
        context.userProvider.handleGuest(
          context,
          action: () {
            context.navigate((context) {
              return const SubscriptionScreen();
            });
          },
        );
      },
      textAlign: TextAlign.center,
      backgroundColor: context.colorPalette.green1B4,
      foregroundColor: context.colorScheme.onSurface,
      text: label ?? context.appLocalization.subscribeNowText(context.appLocalization.appName),
      icon: icon ?? MyIcons.crown,
      iconColor: icon != null ? context.colorPalette.green919 : null,
    );
  }
}
