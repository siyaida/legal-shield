import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/alerts/errors/app_error_widget.dart';
import 'package:legal_shield/network/api_service.dart';
import 'package:legal_shield/network/my_collections.dart';
import 'package:legal_shield/network/my_fields.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/dimensions.dart';
import 'package:legal_shield/utils/my_images.dart';
import 'package:legal_shield/widgets/base_expansion_tile.dart';
import 'package:legal_shield/widgets/legal_scaffold.dart';
import 'package:legal_shield/widgets/notifications_button.dart';

import '../models/faq/faq_model.dart';
import '../widgets/custom_future_builder.dart';

class FaqScreen extends StatefulWidget {
  final String collection;

  const FaqScreen({
    super.key,
    required this.collection,
  });

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  late Future<QuerySnapshot<FaqModel>> _faqsFuture;

  String get _collection => widget.collection;
  bool get _isFAQ => _collection == MyCollections.faqs;

  void _initializeQuery() {
    _faqsFuture = ApiService.build(
      callBack: () async {
        return FirebaseFirestore.instance
            .collection(widget.collection)
            .withConverter<FaqModel>(
              fromFirestore: (snapshot, _) => FaqModel.fromJson(snapshot.data()!),
              toFirestore: (snapshot, _) => snapshot.toJson(),
            )
            .orderBy(MyFields.order)
            .get();
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _initializeQuery();
  }

  @override
  Widget build(BuildContext context) {
    return LegalScaffold(
      image: _isFAQ ? null : MyImages.desert,
      appBar: AppBar(
        centerTitle: false,
        forceMaterialTransparency: !_isFAQ,
        title: Text(_isFAQ ? context.appLocalization.faqs : context.appLocalization.legalQuestions),
        actions: _isFAQ
            ? [
                NotificationsButton(
                  color: context.colorPalette.white,
                ),
              ]
            : null,
      ),
      body: CustomFutureBuilder(
        future: _faqsFuture,
        onError: (error) => AppErrorWidget(
          error: error,
          onRetry: () {
            setState(() {
              _initializeQuery();
            });
          },
        ),
        onComplete: (context, snapshot) {
          return ListView.separated(
            itemCount: snapshot.data!.docs.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            padding: const EdgeInsets.all(kScreenMargin),
            itemBuilder: (context, index) {
              final element = snapshot.data!.docs[index].data();
              return BaseExpansionTile(
                title: context.translate(
                  textEN: element.questionEn!,
                  textAR: element.questionAr!,
                ),
                contentPadding: const EdgeInsets.all(10),
                child: Text(
                  context.translate(
                    textEN: element.answerEn!,
                    textAR: element.answerAr!,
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
