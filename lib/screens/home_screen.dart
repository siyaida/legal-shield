import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/alerts/errors/app_error_widget.dart';
import 'package:legal_shield/models/ad/ad_model.dart';
import 'package:legal_shield/models/provider/provider_model.dart';
import 'package:legal_shield/network/fire_queries.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/widgets/base_icon_button.dart';
import 'package:legal_shield/widgets/custom_future_builder.dart';
import 'package:legal_shield/widgets/custom_network_image.dart';
import 'package:legal_shield/widgets/custom_svg.dart';
import 'package:legal_shield/widgets/kaaba_scaffold.dart';
import 'package:legal_shield/widgets/notifications_button.dart';
import 'package:legal_shield/widgets/user_selector.dart';

import '../network/api_service.dart';
import '../network/my_fields.dart';
import '../widgets/ads_carousel.dart';
import '../widgets/ai_home_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with AutomaticKeepAliveClientMixin {
  late Future<List<dynamic>> _futures;

  void _initialize() {
    _futures = ApiService.build(
      callBack: () async {
        final adsFuture = FirebaseFirestore.instance.ads.orderBy(MyFields.createdAt, descending: true).get().then((value) => value.docs.map((e) => e.data()).toList());
        final providersFuture =
            FirebaseFirestore.instance.providers.limit(10).orderBy(MyFields.createdAt, descending: true).get().then((value) => value.docs.map((e) => e.data()).toList());
        return Future.wait([adsFuture, providersFuture]);
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return CustomFutureBuilder(
        future: _futures,
        onComplete: (context, snapshot) {
          final ads = snapshot.data![0] as List<AdModel>;
          final providers = snapshot.data![1] as List<ProviderModel>;
          return KaabaScaffold(
            alignment: const Alignment(0, 0.6),
            appBar: AppBar(
              leadingWidth: 400,
              leading: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Text(
                      "${context.appLocalization.salam} 👋 ",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Expanded(
                      child: UserSelector(
                        builder: (context, user) {
                          if (user == null || user.displayName == null) {
                            return const SizedBox.shrink();
                          }
                          return Text(
                            user.displayName!,
                            style: TextStyle(
                              fontSize: 16,
                              color: context.colorPalette.primary,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              actions: const [
                NotificationsButton(),
              ],
            ),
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
            body: ListView(
              padding: const EdgeInsets.symmetric(vertical: kScreenMargin),
              children: [
                AdsCarousel(
                  ads: ads,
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
                    itemCount: providers.length,
                    separatorBuilder: (context, index) => const SizedBox(width: 10),
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: kScreenMargin),
                    itemBuilder: (context, index) {
                      final element = providers[index];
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
                              element.thumbnail,
                              height: 81,
                              margin: EdgeInsets.only(bottom: 10),
                            ),
                            Text(
                              context.translate(
                                textEN: element.nameEn,
                                textAR: element.nameAr,
                              ),
                              style: TextStyle(
                                color: context.colorPalette.secondary,
                              ),
                            ),
                            Text(
                              context.translate(textEN: element.descriptionEn, textAR: element.descriptionAr),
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
        },
        onError: (error) {
          return AppErrorWidget(
            error: error,
            onRetry: () {
              setState(() {
                _initialize();
              });
            },
          );
        });
  }

  @override
  bool get wantKeepAlive => true;
}
