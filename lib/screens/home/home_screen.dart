import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/alerts/errors/app_error_widget.dart';
import 'package:legal_shield/models/ad/ad_model.dart';
import 'package:legal_shield/models/provider/provider_model.dart';
import 'package:legal_shield/network/fire_queries.dart';
import 'package:legal_shield/screens/home/widgets/service_container.dart';
import 'package:legal_shield/screens/home/widgets/subscription_button.dart';
import 'package:legal_shield/screens/home/widgets/whatsapp_button.dart';
import 'package:legal_shield/screens/provider/providers_screen.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/widgets/advice.dart';
import 'package:legal_shield/widgets/base_header.dart';
import 'package:legal_shield/widgets/custom_future_builder.dart';
import 'package:legal_shield/widgets/custom_svg.dart';
import 'package:legal_shield/widgets/legal_scaffold.dart';
import 'package:legal_shield/widgets/more_button.dart';
import 'package:legal_shield/widgets/notifications_button.dart';
import 'package:legal_shield/widgets/provider_card.dart';
import 'package:legal_shield/widgets/user_selector.dart';

import '../../network/api_service.dart';
import '../../network/my_collections.dart';
import '../../network/my_fields.dart';
import '../../utils/my_images.dart';
import '../../widgets/ads_carousel.dart';
import '../services/services_screen.dart';
import '../services/widgets/consultation_button.dart';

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
        final adsFuture = FirebaseFirestore.instance.ads
            .orderBy(MyFields.createdAt, descending: true)
            .get()
            .then((value) => value.docs.map((e) => e.data()).toList());
        final providersFuture = FirebaseFirestore.instance.providers
            .limit(10)
            .orderBy(MyFields.order)
            .orderBy(MyFields.createdAt, descending: true)
            .get()
            .then((value) => value.docs.map((e) => e.data()).toList());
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
          return LegalScaffold(
            alignment: const Alignment(0, 0.8),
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
            // bottomNavigationBar: BottomAppBar(
            //   height: 60,
            //   padding: const EdgeInsets.symmetric(vertical: 5, horizontal: kScreenMargin),
            //   child: Row(
            //     spacing: 10,
            //     children: [
            //       Expanded(
            //         child: BaseIconButton(
            //           foregroundColor: context.colorPalette.white,
            //           backgroundColor: context.colorPalette.primary,
            //           onPressed: () {
            //             final number = "${context.getDialCode(kFallBackCountryCode)}${566671537}";
            //             LauncherService.lunch(context, Platform.isAndroid ? "https://wa.me/$number/" : "https://api.whatsapp.com/send?phone=$number");
            //           },
            //           text: context.appLocalization.requestLegalProtection,
            //           icon: MyIcons.shieldCheck,
            //         ),
            //       ),
            //       Expanded(
            //         child: BaseIconButton(
            //           onPressed: () {
            //             context.navigate((context) {
            //               return const PolicyScreen(id: PolicyDocuments.laws);
            //             });
            //           },
            //           foregroundColor: context.colorPalette.secondary,
            //           backgroundColor: context.colorPalette.grey8E8,
            //           text: context.appLocalization.lawsAndRegulations,
            //           icon: MyIcons.shieldMixed,
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            body: ListView(
              padding: const EdgeInsets.symmetric(vertical: kScreenMargin),
              children: [
                AdsCarousel(
                  ads: ads,
                ),
                BaseHeader(
                  contentPadding:
                      const EdgeInsetsDirectional.only(start: 15, end: 10, bottom: 10, top: 10),
                  title: Text(context.appLocalization.services),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: kScreenMargin),
                  child: Row(
                    spacing: 15,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Expanded(
                      //   child: ServiceContainer(
                      //     icon: MyIcons.personalCard,
                      //     label: context.appLocalization.governmentServices,
                      //     onPressed: () {
                      //       context.navigate((context) {
                      //         return const GovernmentalServicesScreen();
                      //       });
                      //     },
                      //   ),
                      // ),
                      SizedBox(
                        width: 120,
                        child: ServiceContainer(
                          icon: MyIcons.kaaba,
                          label: context.appLocalization.hajjAndUmrah,
                          onPressed: () {
                            context.navigate((context) {
                              return ServicesScreen(
                                title: context.appLocalization.hajAndOmraRituals,
                                image: MyImages.desert,
                                withRituals: true,
                                policyCollection: MyCollections.ritualsLawsAndRegulations,
                                faqsCollection: MyCollections.ritualsFAQS,
                                adsCollection: MyCollections.ritualsAds,
                                providersTitle: context.appLocalization.licensedCompanies,
                                providers: providers,
                              );
                            });
                          },
                        ),
                      ),
                      SizedBox(
                        width: 120,
                        child: ServiceContainer(
                          icon: MyIcons.people,
                          label: context.appLocalization.saudiVisitors,
                          onPressed: () {
                            context.navigate((context) {
                              return ServicesScreen(
                                title: context.appLocalization.saudiVisitors,
                                image: MyImages.saudiFlag,
                                withRituals: false,
                                policyCollection: MyCollections.saudiVisitorsLawsAndRegulations,
                                faqsCollection: MyCollections.saudiVisitorsFAQS,
                                adsCollection: MyCollections.saudiVisitorsAds,
                                providersTitle: context.appLocalization.licensedTravelAgencies,
                                providers: const [],
                              );
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: kScreenMargin, vertical: 10),
                  child: UserSelector(
                    builder: (context, user) {
                      return ListBody(
                        children: [
                          const ConsultationButton(),
                          const SizedBox(
                            height: 10,
                          ),
                          const WhatsappButton(),
                          if (user?.subscriptionDate == null) ...[
                            const SizedBox(
                              height: 10,
                            ),
                            const SubscriptionButton(),
                          ],
                        ],
                      );
                    },
                  ),
                ),
                BaseHeader(
                  leading: const CustomSvg(MyIcons.verify),
                  contentPadding:
                      const EdgeInsetsDirectional.only(start: 15, end: 10, bottom: 10, top: 10),
                  title: Text(context.appLocalization.licensedCompanies),
                  trailing: MoreButton(
                    onPressed: () {
                      context.navigate((context) {
                        return const ProvidersScreen();
                      });
                    },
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
                      return ProviderCard(
                        element: element,
                      );
                    },
                  ),
                ),
                Advice(
                  text:
                      "حافظ على جواز سفرك من الضياع او الفقدان وفي حال فقدانه، توجه إلى الجهات المختصة وقدم بلاغاً رسمياً عنه في اسرع وقت",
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
