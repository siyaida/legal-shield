import 'package:flutter/material.dart';
import 'package:legal_shield/helper/launcher_service.dart';
import 'package:legal_shield/network/api_service.dart';
import 'package:legal_shield/network/fire_queries.dart';
import 'package:legal_shield/network/my_fields.dart';
import 'package:legal_shield/screens/services/widgets/icon_tile.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/utils/my_images.dart';
import 'package:legal_shield/widgets/custom_network_image.dart';
import 'package:legal_shield/widgets/fire_paginator/fire_paginator.dart';
import 'package:legal_shield/widgets/legal_scaffold.dart';

class GovernmentalServicesScreen extends StatelessWidget {
  const GovernmentalServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LegalScaffold(
      image: MyImages.saudiFlag,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text(context.appLocalization.governmentServices),
      ),
      body: FirePaginator(
        query: kFirebaseInstant.governmentalServices.orderBy(MyFields.createdAt, descending: true),
        builder: (context, snapshot) {
          return ListView.separated(
            itemCount: snapshot.docs.length,
            padding: const EdgeInsets.all(kScreenMargin),
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              if (snapshot.hasMore && index + 1 == snapshot.docs.length) {
                snapshot.fetchMore();
              }

              if (snapshot.isFetchingMore) {
                return snapshot.toggleLoader();
              }

              final data = snapshot.docs[index].data();
              return GestureDetector(
                onTap: () {
                  LauncherService.lunch(context, data.link!);
                },
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: context.colorPalette.white.withValues(alpha: 0.40),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomNetworkImage(
                        "${data.image}",
                        height: 74,
                        width: 74,
                        margin: const EdgeInsetsDirectional.only(end: 10),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              data.name,
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: context.colorPalette.white,
                              ),
                            ),
                            Text(
                              data.description,
                              style: TextStyle(
                                fontWeight: FontWeight.w400,
                                color: context.colorPalette.white,
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              spacing: 5,
                              children: [
                                Flexible(
                                  child: IconTile(
                                    icon: MyIcons.people,
                                    title: data.target,
                                  ),
                                ),
                                Flexible(
                                  child: IconTile(
                                    icon: MyIcons.clock,
                                    title: data.issuing,
                                  ),
                                ),
                                Flexible(
                                  child: IconTile(
                                    icon: MyIcons.dollarCircle,
                                    title: data.value,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
