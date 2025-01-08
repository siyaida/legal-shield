import 'package:flutter/material.dart';
import 'package:legal_shield/screens/notifications_screen.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

class NotificationsButton extends StatelessWidget {
  const NotificationsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        context.navigate((context) {
          return const NotificationsScreen();
        });
      },
      icon: const CustomSvg(MyIcons.notifications),
    );
  }
}
