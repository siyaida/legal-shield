import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/providers_extension.dart';

import '../../../utils/my_icons.dart';
import '../../../widgets/info_button.dart';
import '../../consultation/chat_screen.dart';

class ConsultationButton extends StatelessWidget {
  const ConsultationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InfoButton(
      onPressed: () {
        context.userProvider.handleGuest(
          context,
          action: () {
            context.navigate((context) {
              return const ChatScreen();
            });
          },
        );
      },
      textAlign: TextAlign.center,
      backgroundColor: context.colorPalette.primary,
      foregroundColor: context.colorPalette.white,
      text: context.appLocalization.immediateLegalConsultation,
      icon: MyIcons.messages4,
    );
  }
}
