import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/ad/ad_model.dart';
import '../models/faq/faq_model.dart';
import '../models/policy/policy_model.dart';
import '../models/provider/provider_model.dart';
import '../models/user/user_model.dart';
import 'my_collections.dart';

extension FireQueries on FirebaseFirestore {
  CollectionReference<UserModel> get users => collection(MyCollections.users).withConverter<UserModel>(
        fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );

  CollectionReference<PolicyModel> get policies => collection(MyCollections.policies).withConverter<PolicyModel>(
        fromFirestore: (snapshot, _) => PolicyModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );

  CollectionReference<AdModel> get ads => collection(MyCollections.ads).withConverter<AdModel>(
        fromFirestore: (snapshot, _) => AdModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );

  CollectionReference<ProviderModel> get providers => collection(MyCollections.providers).withConverter<ProviderModel>(
        fromFirestore: (snapshot, _) => ProviderModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );

  CollectionReference<FaqModel> get faqs => collection(MyCollections.faqs).withConverter<FaqModel>(
        fromFirestore: (snapshot, _) => FaqModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );
}
