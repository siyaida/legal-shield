import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/alerts/errors/app_error_widget.dart';
import 'package:legal_shield/models/legal_advice/legal_advice_model.dart';
import 'package:legal_shield/models/provider/provider_model.dart';
import 'package:legal_shield/network/api_service.dart';
import 'package:legal_shield/network/fire_queries.dart';
import 'package:legal_shield/screens/chatbot_screen.dart';
import 'package:legal_shield/screens/faq_screen.dart';
import 'package:legal_shield/screens/haj_and_omra_rituals/haj_and_omra_rituals.dart';
import 'package:legal_shield/screens/services/widgets/law_container.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/utils/shared_pref.dart';
import 'package:legal_shield/widgets/custom_future_builder.dart';
import 'package:legal_shield/widgets/info_button.dart';
import 'package:legal_shield/widgets/legal_scaffold.dart';

import '../../models/ad/ad_model.dart';
import '../../models/consultation/consultation_model.dart';
import '../../models/policy/policy_model.dart';
import '../../models/user/user_model.dart';
import '../../network/my_fields.dart';
import '../../utils/dimensions.dart';
import '../../utils/enums.dart';
import '../../utils/my_icons.dart';
import '../../widgets/ads_carousel.dart';
import '../../widgets/advice.dart';
import '../../widgets/base_header.dart';
import '../../widgets/custom_svg.dart';
import '../../widgets/more_button.dart';
import '../../widgets/provider_card.dart';
import '../consultation/chat_screen.dart';
import '../home/widgets/service_container.dart';
import '../policies_screen.dart';
import '../provider/providers_screen.dart';

class ServicesScreen extends StatefulWidget {
  final String title;
  final String policyCollection;
  final String faqsCollection;
  final String adsCollection;
  final bool withRituals;
  final List<ProviderModel> providers;
  final String image;

  const ServicesScreen({
    super.key,
    required this.policyCollection,
    required this.faqsCollection,
    required this.title,
    required this.withRituals,
    required this.adsCollection,
    required this.providers,
    required this.image,
  });

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  late Future<List<dynamic>> _futures;
  bool get _withRituals => widget.withRituals;

  void _initialize() {
    _futures = ApiService.build(
      callBack: () async {
        List<Future<dynamic>> list = [];
        final adsFuture = kFirebaseInstant
            .collection(widget.adsCollection)
            .orderBy(MyFields.createdAt, descending: true)
            .withConverter<AdModel>(
              fromFirestore: (snapshot, _) => AdModel.fromJson(snapshot.data()!),
              toFirestore: (snapshot, _) => snapshot.toJson(),
            )
            .get();
        final policesFuture = kFirebaseInstant
            .collection(widget.policyCollection)
            .orderBy(MyFields.createdAt, descending: true)
            .withConverter<PolicyModel>(
              fromFirestore: (snapshot, _) => PolicyModel.fromJson(snapshot.data()!),
              toFirestore: (snapshot, _) => snapshot.toJson(),
            )
            .limit(5)
            .get();
        list.addAll([adsFuture, policesFuture]);
        if (!_withRituals) {
          final adviceFuture = kFirebaseInstant.legalAdvices.doc(LegalAdviceDocId.saudiVisitors).get();
          list.add(adviceFuture);
        }
        return Future.wait(list);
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
    final userProvider = context.userProvider;
    return LegalScaffold(
      image: widget.image,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text(widget.title),
      ),
      body: CustomFutureBuilder(
        future: _futures,
        onComplete: (context, snapshot) {
          final ads = (snapshot.data![0] as QuerySnapshot<AdModel>).docs.map((e) => e.data()).toList();
          final policies = (snapshot.data![1] as QuerySnapshot<PolicyModel>).docs.map((e) => e.data()).toList();
          LegalAdviceModel? advice;
          if (!_withRituals) {
            advice = (snapshot.data![2] as DocumentSnapshot<LegalAdviceModel>).data()!;
          }
          return ListView(
            children: [
              AdsCarousel(
                ads: ads,
              ),
              Padding(
                padding: const EdgeInsets.all(kScreenMargin),
                child: Builder(
                  builder: (context) {
                    return ListBody(
                      children: [
                        if (_withRituals)
                          Row(
                            spacing: 15,
                            children: [
                              Expanded(
                                child: ServiceContainer(
                                  icon: MyIcons.kaaba,
                                  label: context.appLocalization.hajAndOmraRituals,
                                  onPressed: () {
                                    context.navigate((context) {
                                      return const HajAndOmraRituals();
                                    });
                                  },
                                ),
                              ),
                              Expanded(
                                child: ServiceContainer(
                                  icon: MyIcons.messageQuestion,
                                  label: context.appLocalization.legalQuestions,
                                  onPressed: () {
                                    context.navigate((context) {
                                      return FaqScreen(collection: widget.faqsCollection);
                                    });
                                  },
                                ),
                              ),
                              Expanded(
                                child: ServiceContainer(
                                  icon: MyIcons.robot,
                                  label: context.appLocalization.smartGuide,
                                  onPressed: () {
                                    context.navigate((context) {
                                      return const ChatbotScreen();
                                    });
                                  },
                                ),
                              ),
                            ],
                          )
                        else
                          Row(
                            spacing: 10,
                            children: [
                              Expanded(
                                child: InfoButton(
                                  onPressed: () {
                                    context.navigate((context) {
                                      return FaqScreen(
                                        collection: widget.faqsCollection,
                                      );
                                    });
                                  },
                                  text: context.appLocalization.legalQuestions,
                                  icon: MyIcons.messageQuestion,
                                ),
                              ),
                              Expanded(
                                child: InfoButton(
                                  onPressed: () {
                                    context.navigate((context) {
                                      return const ChatbotScreen();
                                    });
                                  },
                                  text: context.appLocalization.smartGuide,
                                  icon: MyIcons.robot,
                                ),
                              ),
                            ],
                          ),
                        const SizedBox(
                          height: 10,
                        ),
                        InfoButton(
                          onPressed: () {
                            context.userProvider.handleGuest(
                              context,
                              action: () {
                                if (MySharedPreferences.consultation == null) {
                                  ApiService.fetch(
                                    context,
                                    callBack: () async {
                                      final id = userProvider.userUid;
                                      final data = ConsultationModel(
                                        id: userProvider.userUid,
                                        user: LightUserModel(
                                          id: id,
                                          displayName: userProvider.userModel.displayName,
                                        ),
                                        clientInChat: true,
                                        createdAt: kNowDate,
                                      );
                                      await FirebaseFirestore.instance.consultations.doc(id).set(data);
                                      MySharedPreferences.consultation = data;
                                      if (context.mounted) {
                                        context.navigate((context) {
                                          return const ChatScreen();
                                        });
                                      }
                                    },
                                  );
                                } else {
                                  context.navigate((context) {
                                    return const ChatScreen();
                                  });
                                }
                              },
                            );
                          },
                          backgroundColor: context.colorPalette.primary,
                          foregroundColor: context.colorPalette.white,
                          text: context.appLocalization.immediateLegalConsultation,
                          icon: MyIcons.faqs,
                        ),
                      ],
                    );
                  },
                ),
              ),
              BaseHeader(
                leading: const CustomSvg(MyIcons.judge),
                contentPadding: const EdgeInsetsDirectional.only(start: 15, end: 10, bottom: 10, top: 10),
                title: Text(context.appLocalization.lawsAndRegulations),
                trailing: MoreButton(
                  foregroundColor: context.colorPalette.white,
                  onPressed: () {
                    context.navigate((context) {
                      return PoliciesScreen(
                        collection: widget.policyCollection,
                      );
                    });
                  },
                ),
              ),
              ListView.separated(
                itemCount: policies.length,
                separatorBuilder: (context, index) => const SizedBox(height: 10),
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: kScreenMargin),
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final element = policies[index];
                  return LawContainer(
                    policy: element,
                  );
                },
              ),
              if (advice != null)
                Advice(
                  text: advice.content,
                  color: context.colorPalette.white,
                ),
              BaseHeader(
                leading: const CustomSvg(MyIcons.informationWhite),
                contentPadding: const EdgeInsetsDirectional.only(start: 15, end: 10, bottom: 10, top: 10),
                title: Text(context.appLocalization.licensedCompanies),
                trailing: MoreButton(
                  foregroundColor: context.colorPalette.white,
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
                  itemCount: widget.providers.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 10),
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: kScreenMargin),
                  itemBuilder: (context, index) {
                    final element = widget.providers[index];
                    return ProviderCard(
                      element: element,
                    );
                  },
                ),
              ),
            ],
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
        },
      ),
    );
  }
}
