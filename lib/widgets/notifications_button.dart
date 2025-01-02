import 'package:flutter/material.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

class NotificationsButton extends StatelessWidget {
  const NotificationsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {},
      icon: const CustomSvg(MyIcons.notifications),
    );
  }
}
