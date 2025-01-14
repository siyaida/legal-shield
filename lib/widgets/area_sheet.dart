import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:legal_shield/network/fire_queries.dart';
import 'package:legal_shield/providers/app_provider.dart';
import 'package:legal_shield/utils/base_extensions.dart';
import 'package:legal_shield/utils/providers_extension.dart';
import 'package:legal_shield/widgets/stretch_button.dart';
import 'package:provider/provider.dart';

import '../alerts/errors/app_error_widget.dart';
import '../models/city/city_model.dart';
import '../models/state/state_model.dart';
import '../network/api_service.dart';
import '../utils/dimensions.dart';
import 'custom_future_builder.dart';
import 'drop_down_editor.dart';

class AreaSheet extends StatefulWidget {
  const AreaSheet({
    super.key,
  });

  @override
  State<AreaSheet> createState() => _AreaSheetState();
}

class _AreaSheetState extends State<AreaSheet> {
  late Future<List<dynamic>> _futures;
  StateModel? _selectedState;
  CityModel? _selectedCity;

  AppProvider get _appProvider => context.appProvider;

  void _init() {
    _futures = ApiService.build(
      callBack: () async {
        late Future<List<StateModel>> statesFuture;
        late Future<List<CityModel>> citiesFuture;
        if (_appProvider.states.isNotEmpty) {
          statesFuture = Future.value(_appProvider.states);
        } else {
          statesFuture = FirebaseFirestore.instance.states.get().then((value) {
            final states = value.docs.map((e) => e.data()).toList();
            _appProvider.states = states;
            return states;
          });
        }

        if (_appProvider.cities.isNotEmpty) {
          citiesFuture = Future.value(_appProvider.cities);
        } else {
          citiesFuture = FirebaseFirestore.instance.cities.get().then((value) {
            final cities = value.docs.map((e) => e.data()).toList();
            _appProvider.cities = cities;
            return cities;
          });
        }

        return Future.wait([statesFuture, citiesFuture]);
      },
    );
  }

  @override
  void initState() {
    super.initState();
    _selectedState = _appProvider.selectedState;
    _selectedCity = _appProvider.selectedCity;
    _init();
  }

  @override
  Widget build(BuildContext context) {
    return CustomFutureBuilder(
      future: _futures,
      onComplete: (context, snapshot) {
        return Consumer<AppProvider>(
          builder: (context, provider, child) {
            final states = snapshot.data![0] as List<StateModel>;
            final cities = snapshot.data![1] as List<CityModel>;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(kScreenMargin).copyWith(top: 0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        context.appLocalization.selectStateAndCity,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: context.colorScheme.primary,
                        ),
                      ),
                      if (_selectedState != null || _selectedCity != null)
                        IconButton(
                          onPressed: () {
                            setState(() {
                              _selectedState = null;
                              _selectedCity = null;
                            });
                          },
                          icon: const Icon(Icons.history),
                        ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  DropDownEditor(
                    value: _selectedState?.id,
                    onChanged: (value) {
                      setState(() {
                        _selectedCity = null;
                        _selectedState = states.firstWhere((e) => e.id == value);
                      });
                    },
                    required: false,
                    title: context.appLocalization.state,
                    items: states.map((element) {
                      return DropdownMenuItem(
                        value: element.id,
                        child: Text(context.translate(textEN: element.nameEn, textAR: element.nameAr)),
                      );
                    }).toList(),
                  ),
                  if (_selectedState != null && _selectedState!.cityIds.isNotEmpty && cities.isNotEmpty)
                    DropDownEditor(
                      key: ValueKey(_selectedState?.id),
                      value: _selectedCity?.id,
                      required: false,
                      onChanged: (value) {
                        setState(() {
                          _selectedCity = cities.firstWhere((e) => e.id == value);
                        });
                      },
                      title: context.appLocalization.city,
                      items: cities.where((e) => _selectedState!.cityIds.contains(e.id)).map((element) {
                        return DropdownMenuItem(
                          value: element.id,
                          child: Text(context.translate(textEN: element.nameEn, textAR: element.nameAr)),
                        );
                      }).toList(),
                    ),
                  StretchedButton(
                    child: Text(context.appLocalization.save),
                    onPressed: () {
                      provider.setValues(s: _selectedState, c: _selectedCity);

                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
      onError: (error) {
        return AppErrorWidget(
          error: error,
          onRetry: () {
            setState(() {
              _init();
            });
          },
        );
      },
    );
  }
}
