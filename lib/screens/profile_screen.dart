import 'package:flutter/material.dart';
import 'package:legal_shield/helper/separator.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_theme.dart';
import 'package:legal_shield/widgets/arrow_forward.dart';
import 'package:legal_shield/widgets/base_header.dart';
import 'package:legal_shield/widgets/kaaba_scaffold.dart';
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
  @override
  Widget build(BuildContext context) {
    return KaabaScaffold(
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
                        return const LanguageScreen();
                      });
                    },
                    leading: const CustomSvg(MyIcons.translate),
                    title: Text(
                      context.appLocalization.changeLanguage,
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
