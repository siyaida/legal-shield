import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:legal_shield/utils/shared_pref.dart';

import '../../models/policy/policy_model.dart';
import '../../network/fire_queries.dart';
import '../../utils/base_extensions.dart';
import '../../widgets/custom_future_builder.dart';
import '../alerts/errors/app_error_widget.dart';
import '../utils/app_constants.dart';

class PolicyScreen extends StatefulWidget {
  final String id;
  final PolicyModel? policy;

  const PolicyScreen({
    super.key,
    required this.id,
    this.policy,
  });

  @override
  State<PolicyScreen> createState() => _PolicyScreenState();
}

class _PolicyScreenState extends State<PolicyScreen> {
  late Future<PolicyModel> _policyFuture;
  String _selectedLanguage = MySharedPreferences.language;

  FirebaseFirestore get _firebaseFirestore => FirebaseFirestore.instance;
  String get _policyId => widget.id;

  void _initializeFuture() {
    if (widget.policy != null) {
      _policyFuture = Future.value(widget.policy);
    } else {
      _policyFuture = _firebaseFirestore.policies.doc(_policyId).get().then((value) => value.data()!);
    }
  }

  List<String> get _languages => [
        "en", // English
        "ar", // Arabic
        "ur", // Urdu
        "fr", // French
        "tr", // Turkish
        "fa" // Persian (Farsi)
      ];

  (String en, String ar) getLabel(String code) {
    switch (code) {
      case "en":
        return ("English", "الإنجليزية");
      case "ar":
        return ("Arabic", "العربية");
      case "ur":
        return ("Urdu", "الأردية");
      case "fr":
        return ("French", "الفرنسية");
      case "tr":
        return ("Turkish", "التركية");
      case "fa":
        return ("Persian", "الفارسية");
      default:
        return ("Unknown", "غير معروف");
    }
  }

  @override
  void initState() {
    super.initState();
    _initializeFuture();
  }

  @override
  Widget build(BuildContext context) {
    return CustomFutureBuilder(
      future: _policyFuture,
      withBackgroundColor: true,
      onComplete: (context, snapshot) {
        return Scaffold(
          appBar: AppBar(
            title: Text(context.translate(
              textEN: snapshot.data!.titleEn!,
              textAR: snapshot.data!.titleAr!,
            )),
            actions: [
              if (_policyId == PolicyDocuments.laws)
                DropdownButton(
                  value: _selectedLanguage,
                  items: _languages.map((e) {
                    final label = getLabel(e);
                    return DropdownMenuItem(
                      value: e,
                      child: Text(
                        context.isLTR ? label.$1 : label.$2,
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedLanguage = value!;
                    });
                  },
                ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Builder(builder: (context) {
              final data = snapshot.data!;
              switch (_selectedLanguage) {
                case "en":
                  return Html(
                    data: data.contentEn,
                  );
                case "ar":
                  return Html(
                    data: data.contentAr,
                  );
                case "ur":
                  return Html(
                    data: data.contentUr,
                  );
                case "fr":
                  return Html(
                    data: data.contentFr,
                  );
                case "tr":
                  return Html(
                    data: data.contentTr,
                  );
                case "fa":
                  return Html(
                    data: data.contentFa,
                  );
                default:
                  return Html(
                    data: data.contentEn,
                  );
              }
            }),
          ),
        );
      },
      onError: (error) {
        return AppErrorWidget(
          error: error,
          onRetry: () {
            setState(() {
              _initializeFuture();
            });
          },
        );
      },
    );
  }
}
