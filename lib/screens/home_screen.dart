import 'package:flutter/material.dart';
import 'package:legal_shield/models/ad/ad_model.dart';
import 'package:legal_shield/utils/app_constants.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

import '../widgets/ads_carousel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
        ],
      ),
    );
  }
}
