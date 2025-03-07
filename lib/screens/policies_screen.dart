import 'package:flutter/material.dart';
import 'package:legal_shield/screens/services/widgets/law_container.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_images.dart';
import 'package:legal_shield/widgets/fire_paginator/fire_paginator.dart';
import 'package:legal_shield/widgets/legal_scaffold.dart';

import '../models/policy/policy_model.dart';
import '../network/api_service.dart';
import '../network/my_fields.dart';
import '../utils/dimensions.dart';

class PoliciesScreen extends StatefulWidget {
  final String collection;

  const PoliciesScreen({
    super.key,
    required this.collection,
  });

  @override
  State<PoliciesScreen> createState() => _PoliciesScreenState();
}

class _PoliciesScreenState extends State<PoliciesScreen> {
  @override
  Widget build(BuildContext context) {
    return LegalScaffold(
      image: MyImages.desert,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text(context.appLocalization.lawsAndRegulations),
      ),
      body: FirePaginator(
        query: kFirebaseInstant.collection(widget.collection).orderBy(MyFields.createdAt, descending: true).withConverter<PolicyModel>(
              fromFirestore: (snapshot, _) => PolicyModel.fromJson(snapshot.data()!),
              toFirestore: (snapshot, _) => snapshot.toJson(),
            ),
        builder: (context, snapshot) {
          return ListView.separated(
            itemCount: snapshot.docs.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            padding: const EdgeInsets.all(kScreenMargin),
            itemBuilder: (context, index) {
              if (snapshot.hasMore && index + 1 == snapshot.docs.length) {
                snapshot.fetchMore();
              }

              if (snapshot.isFetchingMore) {
                return snapshot.toggleLoader();
              }

              final policy = snapshot.docs[index].data();
              return LawContainer(
                policy: policy,
              );
            },
          );
        },
      ),
    );
  }
}
