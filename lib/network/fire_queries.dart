import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:legal_shield/models/city/city_model.dart';
import 'package:legal_shield/models/state/state_model.dart';

import '../models/ad/ad_model.dart';
import '../models/consultation/consultation_model.dart';
import '../models/faq/faq_model.dart';
import '../models/governmental_service/governmental_service_model.dart';
import '../models/legal_advice/legal_advice_model.dart';
import '../models/policy/policy_model.dart';
import '../models/provider/provider_model.dart';
import '../models/ritual/ritual_model.dart';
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

  CollectionReference<StateModel> get states => collection(MyCollections.states).withConverter<StateModel>(
        fromFirestore: (snapshot, _) => StateModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );

  CollectionReference<CityModel> get cities => collection(MyCollections.states).withConverter<CityModel>(
        fromFirestore: (snapshot, _) => CityModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );

  CollectionReference<LegalAdviceModel> get legalAdvices => collection(MyCollections.legalAdvices).withConverter<LegalAdviceModel>(
        fromFirestore: (snapshot, _) => LegalAdviceModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );

  CollectionReference<ConsultationModel> get consultations => collection(MyCollections.consultations).withConverter<ConsultationModel>(
        fromFirestore: (snapshot, _) => ConsultationModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );

  CollectionReference<GovernmentalServiceModel> get governmentalServices => collection(MyCollections.governmentalServices).withConverter<GovernmentalServiceModel>(
        fromFirestore: (snapshot, _) => GovernmentalServiceModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );

  CollectionReference<RitualModel> get hajRituals => collection(MyCollections.hajRituals).withConverter<RitualModel>(
        fromFirestore: (snapshot, _) => RitualModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );

  CollectionReference<RitualModel> get omraRituals => collection(MyCollections.omraRituals).withConverter<RitualModel>(
        fromFirestore: (snapshot, _) => RitualModel.fromJson(snapshot.data()!),
        toFirestore: (snapshot, _) => snapshot.toJson(),
      );
}
