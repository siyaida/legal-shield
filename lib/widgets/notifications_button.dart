import 'package:flutter/material.dart';
import 'package:legal_shield/screens/notifications_screen.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

class NotificationsButton extends StatelessWidget {
  final Color? color;

  const NotificationsButton({
    super.key,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        context.navigate((context) {
          return const NotificationsScreen();
        });
      },
      icon: CustomSvg(
        MyIcons.notifications,
        color: color,
      ),
    );
  }
}
