import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/network/fire_queries.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/widgets/custom_svg.dart';
import 'package:legal_shield/widgets/kaaba_scaffold.dart';

import '../../network/my_fields.dart';
import '../../utils/dimensions.dart';
import '../../widgets/fire_paginator/fire_paginator.dart';
import '../../widgets/provider_card.dart';
import '../../widgets/providers_search_screen.dart';

class ProvidersScreen extends StatefulWidget {
  const ProvidersScreen({super.key});

  @override
  State<ProvidersScreen> createState() => _ProvidersScreenState();
}

class _ProvidersScreenState extends State<ProvidersScreen> {
  @override
  Widget build(BuildContext context) {
    return KaabaScaffold(
      appBar: AppBar(
        title: Text(context.appLocalization.licensedCompanies),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const CustomSvg(MyIcons.filter),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: kScreenMargin, vertical: 10),
            child: ProvidersSearchScreen(),
          ),
        ),
      ),
      body: FirePaginator(
        query: FirebaseFirestore.instance.providers.orderBy(MyFields.order).orderBy(MyFields.createdAt, descending: true),
        builder: (context, snapshot) {
          // if (snapshot.docs.isEmpty) {
          //   return const NoResults();
          // }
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

              final element = snapshot.docs[index].data();
              return ProviderCard(
                element: element,
                big: true,
              );
            },
          );
        },
      ),
    );
  }
}
