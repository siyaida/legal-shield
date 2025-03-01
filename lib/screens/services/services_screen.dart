import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/alerts/errors/app_error_widget.dart';
import 'package:legal_shield/models/legal_advice/legal_advice_model.dart';
import 'package:legal_shield/network/api_service.dart';
import 'package:legal_shield/network/fire_queries.dart';
import 'package:legal_shield/widgets/custom_future_builder.dart';

import '../../models/ad/ad_model.dart';
import '../../models/policy/policy_model.dart';
import '../../network/my_fields.dart';
import '../../utils/enums.dart';
import '../../widgets/ads_carousel.dart';

class ServicesScreen extends StatefulWidget {
  final String title;
  final String policyCollection;
  final String faqsCollection;
  final String adsCollection;
  final bool withRituals;

  const ServicesScreen({
    super.key,
    required this.policyCollection,
    required this.faqsCollection,
    required this.title,
    required this.withRituals,
    required this.adsCollection,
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
            .orderBy(MyFields.order, descending: false)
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
    return Scaffold(
      appBar: AppBar(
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
