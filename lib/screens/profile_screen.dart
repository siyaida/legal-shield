import 'package:flutter/material.dart';
import 'package:legal_shield/alerts/feedback/app_feedback.dart';
import 'package:legal_shield/helper/separator.dart';
import 'package:legal_shield/screens/home/widgets/whatsapp_button.dart';
import 'package:legal_shield/screens/policy_screen.dart';
import 'package:legal_shield/utils/app_constants.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_theme.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/widgets/arrow_forward.dart';
import 'package:legal_shield/widgets/base_header.dart';
import 'package:legal_shield/widgets/legal_scaffold.dart';
import 'package:legal_shield/widgets/notifications_button.dart';
import 'package:legal_shield/widgets/profile_header.dart';

import '../utils/my_icons.dart';
import '../widgets/custom_svg.dart';
import 'langauge_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _showDeleteAccountDialog(BuildContext context) {
    context
        .showDialog(
      titleText: context.appLocalization.deleteAccountTitle,
      bodyText: context.appLocalization.deleteAccountBody,
      warning: true,
    )
        .then((value) {
      if (value != null && context.mounted) {
        context.userProvider.deleteAccount(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return LegalScaffold(
      appBar: AppBar(
        title: Text(context.appLocalization.personalProfile),
        centerTitle: false,
        actions: const [
          NotificationsButton(),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: kScreenMargin),
        child: Column(
          children: [
            const ProfileHeader(),
            BaseHeader(
              title: Text(context.appLocalization.menu),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
            ),
            Theme(
              data: Theme.of(context).copyWith(
                listTileTheme: ListTileThemeData(
                  minTileHeight: 48,
                  tileColor: context.colorPalette.grey8E8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  titleTextStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    fontFamily: MyTheme.fontFamily,
                    color: context.colorPalette.black030,
                  ),
                ),
              ),
              child: ListBody(
                children: [
                  ListTile(
                    onTap: () {
                      context.navigate((context) {
                        return const PolicyScreen(
                          id: PolicyDocuments.termsOfUse,
                        );
                      });
                    },
                    leading: const CustomSvg(MyIcons.tickCircle),
                    title: Text(
                      context.appLocalization.termsAndConditions,
                    ),
                    trailing: const ArrowForward(),
                  ),
                  ListTile(
                    onTap: () {
                      context.navigate((context) {
                        return const PolicyScreen(
                          id: PolicyDocuments.privacyPolicy,
                        );
                      });
                    },
                    leading: const CustomSvg(MyIcons.information),
                    title: Text(
                      context.appLocalization.privacyPolicy,
                    ),
                    trailing: const ArrowForward(),
                  ),
                  ListTile(
                    onTap: () {
                      WhatsappButton.openWhatsApp(context);
                    },
                    leading: const CustomSvg(MyIcons.messages2),
                    title: Text(
                      context.appLocalization.contactUs,
                    ),
                    trailing: const ArrowForward(),
                  ),
                  ListTile(
                    onTap: () {
                      context.navigate((context) {
                        return const LanguageScreen();
                      });
                    },
                    leading: const CustomSvg(MyIcons.translate),
                    title: Text(
                      context.appLocalization.changeLanguage,
                    ),
                    trailing: const ArrowForward(),
                  ),
                  ListTile(
                    onTap: () {
                      WhatsappButton.openWhatsApp(context);
                    },
                    leading: const CustomSvg(MyIcons.danger),
                    title: Text(
                      context.appLocalization.complaintsAndSuggestions,
                    ),
                    trailing: const ArrowForward(),
                  ),
                  if (context.userProvider.isAuthenticated)
                    ListTile(
                      onTap: () {
                        _showDeleteAccountDialog(context);
                      },
                      leading: const CustomSvg(MyIcons.profileDelete),
                      title: Text(
                        context.appLocalization.deleteAccount,
                      ),
                      trailing: const ArrowForward(),
                    ),
                ].separator(const SizedBox(height: 10)).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
