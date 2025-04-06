import 'package:flutter/material.dart';
import 'package:legal_shield/screens/subscription/subscription_screen.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

class NoSubscriptionContainer extends StatefulWidget {
  const NoSubscriptionContainer({super.key});

  @override
  State<NoSubscriptionContainer> createState() => _NoSubscriptionContainerState();
}

class _NoSubscriptionContainerState extends State<NoSubscriptionContainer> {
  bool _offStage = false;

  @override
  Widget build(BuildContext context) {
    return Offstage(
      offstage: _offStage,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
        decoration: BoxDecoration(
          color: context.colorPalette.grey8E8,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  _offStage = !_offStage;
                });
              },
              child: const CustomSvg(
                MyIcons.close,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              context.appLocalization.noSubscriptionText,
              style: TextStyle(
                color: context.colorPalette.black030,
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Spacer(),
            FilledButton(
              onPressed: () {
                context.navigate((context) {
                  return const SubscriptionScreen();
                });
              },
              style: FilledButton.styleFrom(
                backgroundColor: context.colorPalette.green773,
                foregroundColor: context.colorPalette.white,
              ),
              child: Text(context.appLocalization.subscribeNow),
            )
          ],
        ),
      ),
    );
  }
}
