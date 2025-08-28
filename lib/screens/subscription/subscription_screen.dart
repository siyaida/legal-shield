import 'package:flutter/material.dart';
import 'package:legal_shield/alerts/feedback/app_feedback.dart';
import 'package:legal_shield/helper/separator.dart';
import 'package:legal_shield/helper/sub_date_extension.dart';
import 'package:legal_shield/network/api_service.dart';
import 'package:legal_shield/network/my_collections.dart';
import 'package:legal_shield/network/my_fields.dart';
import 'package:legal_shield/screens/home/widgets/whatsapp_button.dart';
import 'package:legal_shield/screens/policy_screen.dart';
import 'package:legal_shield/utils/app_constants.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/utils/my_images.dart';
import 'package:legal_shield/utils/my_theme.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/utils/shared_pref.dart';
import 'package:legal_shield/widgets/arrow_forward.dart';
import 'package:legal_shield/widgets/base_editor.dart';
import 'package:legal_shield/widgets/custom_svg.dart';

import '../../models/residence/residence_model.dart';
import '../../widgets/base_header.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  var _number = '';

  String? get _subscriptionDate => MySharedPreferences.user?.subscriptionDate;
  bool get _hasSubscription => _subscriptionDate != null;

  void _subscribe(BuildContext context) {
    ApiService.fetch(
      context,
      callBack: () async {
        final snapshot = await kFirebaseInstant
            .collectionGroup(MyCollections.residencePermits)
            .where(MyFields.id, isEqualTo: _number.trim().toLowerCase())
            .withConverter<ResidenceModel>(
              fromFirestore: (snapshot, _) => ResidenceModel.fromJson(snapshot.data()!),
              toFirestore: (snapshot, _) => snapshot.toJson(),
            )
            .limit(1)
            .get();
        if (snapshot.docs.isNotEmpty && context.mounted) {
          await context.userProvider.userDocRef.update({
            MyFields.subscriptionDate: DateTime.now().toIso8601String(),
          });
          if (context.mounted) {
            context.showSnackBar(context.appLocalization.subscriptionSuccessMsg);
            Navigator.pop(context);
          }
        } else if (context.mounted) {
          context.showSnackBar(context.appLocalization.codeError);
        }
      },
    );
  }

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
              title: Text(context.appLocalization.subscription),
              flexibleSpace: FlexibleSpaceBar(
                centerTitle: true,
                background: Image.asset(
                  MyImages.subCover,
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
                  if (_hasSubscription)
                    ListTile(
                      leading: const CustomSvg(MyIcons.userTick),
                      title: Text(
                        context.appLocalization
                            .subscriptionActiveUntil(_subscriptionDate!.formatSub),
                      ),
                    )
                  else ...[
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
                      onChanged: (value) {
                        _number = value;
                        if (value.isEmpty || value.length == 1) {
                          setState(() {});
                        }
                      },
                      suffixIconConstraints: const BoxConstraints(
                        maxHeight: 40,
                      ),
                      suffixIcon: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 3),
                        child: FilledButton(
                          onPressed: _number.isNotEmpty
                              ? () {
                                  _subscribe(context);
                                }
                              : null,
                          style: FilledButton.styleFrom(
                            backgroundColor: context.colorPalette.green773,
                            foregroundColor: context.colorPalette.white,
                          ),
                          child: Text(context.appLocalization.activateSubscription),
                        ),
                      ),
                    ),
                  ],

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
                      ListTile(
                        onTap: () {
                          WhatsappButton.openWhatsApp(context);
                        },
                        leading: const CustomSvg(MyIcons.messages2),
                        title: Text(context.appLocalization.contactCustomerService),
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
