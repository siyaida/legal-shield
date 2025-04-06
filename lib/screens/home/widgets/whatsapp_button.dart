import 'dart:io';

import 'package:flutter/material.dart';
import 'package:legal_shield/utils/base_extensions.dart';

import '../../../helper/launcher_service.dart';
import '../../../utils/my_icons.dart';
import '../../../widgets/info_button.dart';

class WhatsappButton extends StatelessWidget {
  const WhatsappButton({super.key});

  static openWhatsApp(BuildContext context) {
    const number = "+966509062783";
    LauncherService.lunch(
      context,
      Platform.isAndroid ? "https://wa.me/$number/" : "https://api.whatsapp.com/send?phone=$number",
    );
  }

  @override
  Widget build(BuildContext context) {
    return InfoButton(
      onPressed: () {
        openWhatsApp(context);
      },
      textAlign: TextAlign.center,
      backgroundColor: context.colorPalette.greyADA,
      foregroundColor: context.colorPalette.blackC0C,
      text: context.appLocalization.contactUsOnWhatsAppText,
      icon: MyIcons.whatsappDark,
    );
  }
}
