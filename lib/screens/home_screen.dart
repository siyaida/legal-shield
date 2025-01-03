import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/models/ad/ad_model.dart';
import 'package:legal_shield/utils/app_constants.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/widgets/base_icon_button.dart';
import 'package:legal_shield/widgets/custom_network_image.dart';
import 'package:legal_shield/widgets/custom_svg.dart';
import 'package:legal_shield/widgets/kaaba_scaffold.dart';
import 'package:legal_shield/widgets/notifications_button.dart';

import '../widgets/ads_carousel.dart';
import '../widgets/ai_home_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return KaabaScaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final auth = await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: "test@gmail.com",
            password: "123456",
          );
          context.userProvider.register(
            context,
            auth,
            provider: "PHONE",
            guestRoute: null,
          );
        },
      ),
      alignment: const Alignment(0, 0.6),
      bottomNavigationBar: BottomAppBar(
        height: 133,
        child: Column(
          spacing: 10,
          children: [
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: BaseIconButton(
                    foregroundColor: context.colorPalette.white,
                    backgroundColor: context.colorPalette.primary,
                    onPressed: () {},
                    text: context.appLocalization.requestLegalProtection,
                    icon: MyIcons.shieldCheck,
                  ),
                ),
                Expanded(
                  child: BaseIconButton(
                    onPressed: () {},
                    foregroundColor: context.colorPalette.secondary,
                    backgroundColor: context.colorPalette.grey8E8,
                    text: context.appLocalization.lawsAndRegulations,
                    icon: MyIcons.shieldMixed,
                  ),
                ),
              ],
            ),
            const AiHomeButton(),
          ],
        ),
      ),
      appBar: AppBar(
        leadingWidth: 200,
        leading: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Text(
                "${context.appLocalization.helloDear} 👋 ",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Expanded(
                child: Text(
                  "Khaled",
                  style: TextStyle(
                    fontSize: 16,
                    color: context.colorPalette.primary,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        actions: const [
          NotificationsButton(),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: kScreenMargin),
        children: [
          AdsCarousel(
            ads: [
              AdModel(
                imageURL: kFakeImage,
              ),
              AdModel(
                imageURL: kFakeImage,
              ),
            ],
          ),
          ListTile(
            leading: const CustomSvg(MyIcons.verify),
            title: Text(context.appLocalization.licensedCompanies),
            contentPadding: const EdgeInsetsDirectional.only(start: 15, end: 10),
            horizontalTitleGap: 5,
            trailing: TextButton(
              onPressed: () {},
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(context.appLocalization.more),
                  Icon(
                    Icons.arrow_forward_ios,
                    color: context.colorPalette.secondary,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 150,
            child: ListView.separated(
              itemCount: 4,
              separatorBuilder: (context, index) => const SizedBox(width: 10),
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: kScreenMargin),
              itemBuilder: (context, index) {
                return Container(
                  width: 170,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: context.colorPalette.grey7E7,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomNetworkImage(
                        kFakeImage,
                        height: 81,
                        margin: EdgeInsets.only(bottom: 10),
                      ),
                      Text(
                        "شركة نسك السعودية",
                        style: TextStyle(
                          color: context.colorPalette.secondary,
                        ),
                      ),
                      Text(
                        "مكة، السعودية",
                        style: TextStyle(
                          color: context.colorPalette.greyE6E,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: kScreenMargin, vertical: kScreenMargin),
            child: ListBody(
              children: [
                Text(
                  "نصيحة قانونية",
                  style: TextStyle(
                    fontSize: 16,
                    color: context.colorPalette.primary,
                  ),
                ),
                Text(
                  "حافظ على جواز سفرك من الضياع او الفقدان وفي حال فقدانه، توجه إلى الجهات المختصة وقدم بلاغاً رسمياً عنه في اسرع وقت",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
