import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/widgets/user_selector.dart';

import '../../../utils/my_icons.dart';
import '../../../widgets/info_button.dart';
import '../../consultation/chat_screen.dart';
import '../../subscription/subscription_screen.dart';

class ConsultationButton extends StatelessWidget {
  const ConsultationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return UserSelector(builder: (context, user) {
      return InfoButton(
        onPressed: () {
          context.userProvider.handleGuest(
            context,
            action: () {
              if (user?.subscriptionDate != null) {
                context.navigate((context) {
                  return const ChatScreen();
                });
              } else {
                context.navigate((context) {
                  return const SubscriptionScreen();
                });
              }
            },
          );
        },
        textAlign: TextAlign.center,
        backgroundColor: context.colorPalette.primary,
        foregroundColor: context.colorPalette.white,
        text: context.appLocalization.immediateLegalConsultation,
        icon: MyIcons.messages4,
      );
    });
  }
}
