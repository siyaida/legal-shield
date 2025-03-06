import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' as intl;
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/utils/my_theme.dart';
import 'package:legal_shield/widgets/custom_svg.dart';
import 'package:legal_shield/widgets/legal_scaffold.dart';

import '../../models/notification/notification_model.dart';
import '../../network/my_collections.dart';
import '../../network/my_fields.dart';
import '../../notifications/notifications_route.dart';
import '../../utils/shared_pref.dart';
import '../widgets/custom_firestore_query_builder.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> with AutomaticKeepAliveClientMixin {
  late Query<NotificationModel> _notificationsQuery;

  void _initializeQuery() {
    _notificationsQuery = FirebaseFirestore.instance
        .collectionGroup(MyCollections.notifications)
        .where(MyFields.topic, isEqualTo: 'all_${MySharedPreferences.language}')
        .orderBy(MyFields.createdAt, descending: true)
        .withConverter<NotificationModel>(
          fromFirestore: (snapshot, _) => NotificationModel.fromJson(snapshot.data()!),
          toFirestore: (snapshot, _) => snapshot.toJson(),
        );
  }

  @override
  void initState() {
    super.initState();
    _initializeQuery();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return LegalScaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          context.appLocalization.notifications,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: CustomFirestoreQueryBuilder(
        query: _notificationsQuery,
        onComplete: (context, snapshot) {
          // if (snapshot.docs.isEmpty) {
          //   return EmptyWidget(
          //     icon: FontAwesomeIcons.bell,
          //     title: context.appLocalization.emptyNotificationsTitle,
          //     body: context.appLocalization.emptyNotificationsBody,
          //   );
          // }

          return ListView.separated(
            separatorBuilder: (context, index) => Divider(color: context.colorPalette.grey9D9),
            itemCount: snapshot.docs.length,
            padding: const EdgeInsets.all(kScreenMargin),
            itemBuilder: (context, index) {
              if (snapshot.hasMore && index + 1 == snapshot.docs.length) {
                snapshot.fetchMore();
              }

              final notification = snapshot.docs[index].data();
              final id = notification.data?.id;
              return GestureDetector(
                onTap: () {
                  final type = notification.data?.type;
                  NotificationsRouteHandler.toggle(context, id: id, type: type);
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 70,
                          height: 70,
                          margin: const EdgeInsetsDirectional.only(end: 10),
                          decoration: BoxDecoration(
                            color: context.colorPalette.grey9D9,
                            borderRadius: BorderRadius.circular(MyTheme.radiusSecondary),
                          ),
                          padding: const EdgeInsets.all(10),
                          child: const CustomSvg(
                            MyIcons.logo,
                          ),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                notification.notification!.title!,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                notification.notification!.body!,
                                style: const TextStyle(
                                  fontSize: 12,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (notification.createdAt != null)
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: Text(
                          intl.DateFormat.yMd().add_jm().format(notification.createdAt!),
                          style: const TextStyle(
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
