import 'package:flutter/material.dart';
import 'package:legal_shield/helper/separator.dart';
import 'package:legal_shield/screens/policy_screen.dart';
import 'package:legal_shield/utils/app_constants.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/utils/my_images.dart';
import 'package:legal_shield/utils/my_theme.dart';
import 'package:legal_shield/widgets/arrow_forward.dart';
import 'package:legal_shield/widgets/base_editor.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

import '../../widgets/base_header.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTileTheme(
      data: ListTileThemeData(
        minTileHeight: 30,
        contentPadding: EdgeInsets.zero,
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 14,
          fontFamily: MyTheme.fontFamily,
          color: context.colorScheme.onSurface,
        ),
      ),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 248,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                centerTitle: true,
                background: Image.asset(
                  MyImages.desert,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(kScreenMargin),
              sliver: SliverList.list(
                children: [
                  ///Content
                  BaseHeader(
                    title: Text(context.appLocalization.proShieldFeatures),
                  ),
                  ListTile(
                    leading: const CustomSvg(MyIcons.calendar2),
                    title: Text(
                      context.appLocalization.bookLawyerAppointment,
                    ),
                  ),
                  const Divider(
                    height: 0,
                    indent: 20,
                  ),
                  ListTile(
                    leading: const CustomSvg(MyIcons.messages3),
                    title: Text(
                      context.appLocalization.chatWithLawyer,
                    ),
                  ),
                  const Divider(
                    height: 0,
                    indent: 20,
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  ///Subscription
                  BaseHeader(
                    title: Text(context.appLocalization.currentSubscription),
                  ),
                  ListTile(
                    leading: const CustomSvg(MyIcons.userTick),
                    title: Text(
                      context.appLocalization.subscriptionActiveUntil('88-8'),
                    ),
                  ),
                  ListTile(
                    leading: const CustomSvg(MyIcons.userRemove),
                    title: Text(
                      context.appLocalization.noActiveSubscription,
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    context.appLocalization.provideIdToActivate,
                  ),
                  BaseEditor(
                    hintText: context.appLocalization.activationCode,
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: FilledButton(
                        onPressed: () {},
                        style: FilledButton.styleFrom(
                          backgroundColor: context.colorPalette.green773,
                          foregroundColor: context.colorPalette.white,
                        ),
                        child: Text(context.appLocalization.activateSubscription),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  ListBody(
                    children: [
                      ListTile(
                        onTap: () {
                          context.navigate((context) {
                            return const PolicyScreen(id: PolicyDocuments.termsOfUse);
                          });
                        },
                        leading: const CustomSvg(MyIcons.tickCircle),
                        title: Text(context.appLocalization.termsAndConditions),
                        trailing: const ArrowForward(),
                      ),
                      ListTile(
                        onTap: () {
                          context.navigate((context) {
                            return const PolicyScreen(id: PolicyDocuments.privacyPolicy);
                          });
                        },
                        leading: const CustomSvg(MyIcons.information),
                        title: Text(context.appLocalization.privacyPolicy),
                        trailing: const ArrowForward(),
                      ),
                    ].separator(const Divider(height: 0)).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
