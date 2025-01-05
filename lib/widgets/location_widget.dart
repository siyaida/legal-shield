import 'package:flutter/material.dart';
import 'package:legal_shield/models/city/city_model.dart';
import 'package:legal_shield/models/state/state_model.dart';
import 'package:legal_shield/utils/base_extensions.dart';

import '../utils/my_icons.dart';
import 'custom_svg.dart';

class LocationWidget extends StatelessWidget {
  final LightStateModel state;
  final LightCityModel city;

  const LocationWidget({
    super.key,
    required this.state,
    required this.city,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CustomSvg(MyIcons.marker),
        Text.rich(
          style: TextStyle(
            color: context.colorPalette.blackC0C,
          ),
          TextSpan(
            children: [
              TextSpan(
                text: context.translate(textEN: state.nameEn, textAR: state.nameAr),
              ),
              TextSpan(
                text: " ,${context.translate(textEN: city.nameEn, textAR: city.nameAr)}",
              ),
            ],
          ),
        ),
      ],
    );
  }
}
