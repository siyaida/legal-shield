import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/alerts/feedback/app_feedback.dart';
import 'package:legal_shield/network/fire_queries.dart';
import 'package:legal_shield/providers/app_provider.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/my_icons.dart';
import 'package:legal_shield/widgets/custom_svg.dart';
import 'package:legal_shield/widgets/legal_scaffold.dart';
import 'package:provider/provider.dart';

import '../../models/city/city_model.dart';
import '../../models/state/state_model.dart';
import '../../network/my_fields.dart';
import '../../utils/dimensions.dart';
import '../../widgets/area_sheet.dart';
import '../../widgets/fire_paginator/fire_paginator.dart';
import '../../widgets/provider_card.dart';
import '../../widgets/providers_search_screen.dart';

class ProvidersScreen extends StatefulWidget {
  final bool? isTourism;
  final String? title;

  const ProvidersScreen({
    super.key,
    this.isTourism,
    this.title,
  });

  @override
  State<ProvidersScreen> createState() => _ProvidersScreenState();
}

class _ProvidersScreenState extends State<ProvidersScreen> {
  void _openSheet(
    BuildContext context, {
    required StateModel? selectedState,
    required CityModel? selectedCity,
  }) {
    context.showBottomSheet<(StateModel?, CityModel?)?>(
      context,
      maxHeight: 300,
      builder: (BuildContext context) {
        return const AreaSheet();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context, listen: true);
    final selectedState = appProvider.selectedState;
    final selectedCity = appProvider.selectedCity;
    final bool hasSelection = selectedState != null || selectedCity != null;
    return LegalScaffold(
      appBar: AppBar(
        title: Text(widget.title ?? context.appLocalization.licensedCompanies),
        forceMaterialTransparency: true,
        actions: [
          IconButton(
            onPressed: () {
              _openSheet(
                context,
                selectedState: null,
                selectedCity: null,
              );
            },
            icon: Badge(
              isLabelVisible: hasSelection,
              child: const CustomSvg(MyIcons.filter),
            ),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(50),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: kScreenMargin),
            child: ProvidersSearchScreen(),
          ),
        ),
      ),
      body: Column(
        children: [
          Offstage(
            offstage: !hasSelection,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: kScreenMargin).copyWith(bottom: 0),
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    if (selectedState != null)
                      Chip(
                        label: Text(
                          context.translate(
                            textEN: selectedState.nameEn,
                            textAR: selectedState.nameAr,
                          ),
                        ),
                        onDeleted: () {
                          appProvider.setValues(
                            s: null,
                            c: selectedCity,
                          );
                        },
                      ),
                    if (selectedCity != null)
                      Chip(
                        label: Text(
                          context.translate(
                            textEN: selectedCity.nameEn,
                            textAR: selectedCity.nameAr,
                          ),
                        ),
                        onDeleted: () {
                          appProvider.setValues(
                            s: selectedState,
                            c: null,
                          );
                        },
                      ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: FirePaginator(
              key: ValueKey("${selectedState?.id}${selectedCity?.id}"),
              query: FirebaseFirestore.instance.providers
                  .where(MyFields.isTourism, isEqualTo: widget.isTourism)
                  .orderBy(MyFields.order)
                  .orderBy(MyFields.createdAt, descending: true)
                  .where("state.id", isEqualTo: selectedState?.id)
                  .where("city.id", isEqualTo: selectedCity?.id),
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
          ),
        ],
      ),
    );
  }
}
